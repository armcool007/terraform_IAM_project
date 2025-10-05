#creating users
resource "aws_iam_user" "tester_user" {
	for_each=toset(var.usernames)
	name=each.value
}
#creating gp
resource "aws_iam_group" "tester_gp" {
	name="tester_group"
}
#adding users to above created gp
resource "aws_iam_group_membership" "tester_mem" {
	name="tester-member"
	users=keys(aws_iam_user.tester_user)
	group=aws_iam_group.tester_gp.name
}
#adding policy to gp
resource "aws_iam_group_policy" "tester_policy" {
	name="tester-policy"
	group=aws_iam_group.tester_gp.name
	policy=file("${path.module}/policy.json")
}
