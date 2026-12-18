<#
.SYNOPSIS
PowerShell runner for standalone skill repository pmg-churn-exit-interview-synthesis.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pmg-churn-exit-interview-synthesis'
)

$ErrorActionPreference = 'Stop'
$SkillId = '265'
$SkillSlug = 'pmg-churn-exit-interview-synthesis'
$RepoUrl = 'https://github.com/vbc-official/pmg-churn-exit-interview-synthesis.git'

$RequiredInputs = @(
    @{ Field = 'Cancellation Survey & CRM Data'; Detail = 'Structured exit reasons, free-text comments, plan tier, tenure at cancel, and MRR/ARR per churned account.' },
    @{ Field = 'Usage Telemetry Before Churn'; Detail = 'Last active date, key feature adoption, and support ticket history in the 30 days prior to cancellation.' },
    @{ Field = 'Exit Interview Transcripts (Optional)'; Detail = 'Notes from post-cancel calls with churned champions or buyers.' },
    @{ Field = 'Retention Target'; Detail = 'Current gross/net logo or revenue churn rate and target reduction.' }
)
$Checklist = @(
    'Normalized churn taxonomy with voluntary vs. involuntary and controllable vs. uncontrollable splits.',
    'Tenure-by-MRR churn Pareto chart/table identifying top 3 recoverable revenue leaks.',
    'Pre-churn leading-indicator summary and verbatim customer evidence.',
    'Prioritized retention action plan with projected MRR recovery and improved exit-survey design.'
)

$WorkflowSteps = @(
    @{ Step = 'Clean and Normalize Churn Taxonomy'; Actions = @('Map raw survey options and free-text ''Other'' responses into a mutually exclusive taxonomy: Onboarding/Activation, Missing Feature, Reliability/Bugs, Price/Value, Switched to Competitor, No Longer Needed.', 'Separate voluntary churn from involuntary failed-payment churn (which belongs to dunning/billing recovery).') },
    @{ Step = 'Segment by Tenure and Revenue Impact'; Actions = @('Cross-tabulate churn reasons by account tenure (<= 30 days, 31-90 days, 90+ days) and lost MRR.', 'Identify whether early-tenure churn stems from over-promised marketing or stalled setup.') },
    @{ Step = 'Trace Pre-Churn Behavioral Signals'; Actions = @('Compare product usage of churned accounts against retained cohorts to find leading drop-off indicators.', 'Check if ''Too Expensive'' actually means ''Low Utilization'' (value perception problem rather than list price).') },
    @{ Step = 'Run Root-Cause Synthesis and Opportunity Sizing'; Actions = @('Rank top 3 controllable churn drivers by recoverable ARR and fix feasibility.', 'Extract verbatim customer quotes that illustrate the exact breaking point for each top driver.') },
    @{ Step = 'Convert Findings into Retention Interventions'; Actions = @('Propose targeted fixes: onboarding nudges for Day-30 churn, reliability sprints for bug churn, or pause-plan/downgrade saves for seasonal churn.', 'Upgrade the cancellation flow with dynamic save offers only where ethical and value-aligned (never dark-pattern traps).') }
)
$Rules = @(
    'Revenue-Weighted Prioritization: Rank churn drivers by `Lost MRR Attributable to Driver`, not raw count alone.',
    'Controllable Churn Filter: Exclude involuntary billing failures and business closures when evaluating product-market fit.',
    'Tenure Split Rule: Never mix Day-14 churn and Year-2 churn in the same root-cause bucket; their fixes are fundamentally different.',
    'Zero Dark Patterns: Cancellation flows must remain 1-click accessible and honest; use save offers (pause, lower tier) without hiding the cancel button.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Synthesizing Churn Exit Surveys and Cancellation Reasons into Roadmap Fixes'
            Category = 'Product Management & Agile'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
