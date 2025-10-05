#creating users
resource "aws_iam_user" "dev_user" {
	for_each=toset(var.usernames)
	name=each.value
}
#creating gp
resource "aws_iam_group" "dev_gp" {
	name="developer-group"
}
#adding users to above created gp
resource "aws_iam_group_membership" "dev_adding_user" {
	name="dev-user-adding"
	users=keys(aws_iam_user.dev_user)
	group=aws_iam_group.dev_gp.name
}
#adding policy to gp
resource "aws_iam_group_policy" "dev_policy" {
	name="dev-policy"
	group=aws_iam_group.dev_gp.name
	policy=file("${path.module}/policy.json")
}
	
