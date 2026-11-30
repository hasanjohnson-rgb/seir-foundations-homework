
## 5.4 — EC2 Instance Evidence Table

| Instance | Date (local) | Time zone | AZ | Public subnet (from my design) | Private IPv4 | VPC ID | Instance ID | Public IPv4 DNS | Screenshot | Terminated? |
|---|---|---|---|---|---|---|---|---|---|---|
| A | 2026-11-27 | America/Los_Angeles | us-east-1a | 10.174.1.0/24 | 10.174.1.68 | vpc-0e6ff8fb563bc4e68 | i-0533eac6acffb6d5b | ec2-44-198-158-254.compute-1.amazonaws.com | screenshots/public_subnet_a.jpg | Yes |
| B | 2026-11-27 | America/Los_Angeles | us-east-1b | 10.174.2.0/24 | 10.174.2.189 | vpc-0e6ff8fb563bc4e68 | i-062fd0bd346bccd30 | ec2-54-197-156-70.compute-1.amazonaws.com | screenshots/public_subnet_b.jpg | Yes |
| C | 2026-11-27 | America/Los_Angeles | us-east-1c | 10.174.3.0/24 | 10.174.3.17 | vpc-0e6ff8fb563bc4e68 | i-0c186cf7b73b31d9a | ec2-54-84-129-119.compute-1.amazonaws.com | screenshots/public_subnet_c.jpg | Yes |

## Homework Evidence Checklist

| Item | File | Done? |
|---|---|---|
| Bahga Section 2.6 | — | Yes |
| RFC_1918_Explanation.md | — | Yes |
| Maarek SAA Section 27 | screenshots/Maarek_Section27_quiz.jpg | Yes |
| Subnet Mask - Explained video | — | Yes |
| Professor Messer Network+ 1.6 and 1.7 | — | Yes |
| Network architecture | network_architecture_HasanJohnson.txt | Yes |
| Class EC2 lab: Public Subnet A | screenshots/public_subnet_a.jpg | Yes |
| Class EC2 lab: Public Subnet B | screenshots/public_subnet_b.jpg | Yes |
| Class EC2 lab: Public Subnet C | screenshots/public_subnet_c.jpg | Yes |
| EC2 instance evidence table | README.md | Yes |
| Notes: How I put each EC2 in a different subnet | lesson4_notes.md | Yes |
| Cisco Binary Game | screenshots/binary_game_high_score.jpg | Yes |
| Subnetting practice (20 questions) | subnetting_practice_HasanJohnson.txt | Yes |

## Homework Results

**My binary game high score:** 9,500 points, Level 4, achieved November 29, 2026.

**Subnetting practice:** Completed all 20 questions. My guided-practice score was 6/20 (30%). I worked through the questions with instructional assistance and documented my corrections. An independent first-attempt score was not established.

**Question that took me the longest:** Question 18, which required designing nine non-overlapping subnets with different minimum usable address requirements.

**My VPC CIDR and region:** 10.174.0.0/16 in us-east-1.

**The hardest part of the design:** The hardest part was calculating subnet boundaries and ensuring that none of the nine subnets overlapped. I also had to ensure that the public, private application, and private database subnets were properly distributed across three Availability Zones.