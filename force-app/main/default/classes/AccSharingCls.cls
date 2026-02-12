public class AccSharingCls {
    public static void shareAccount(Id accountId, Id userId) {
        AccountShare shareRecord = new AccountShare();
        shareRecord.AccountId = accountId;
        shareRecord.UserOrGroupId = userId;
        shareRecord.AccountAccessLevel = 'Edit';    
        shareRecord.OpportunityAccessLevel = 'Read';
        shareRecord.RowCause = Schema.AccountShare.RowCause.Manual; 
        insert shareRecord;
    }
}