module Accounts
  class BudgetTransactionDeleter < ApplicationService
    def delete_transaction(stable:, description:, amount:)
      transaction = Account::Budget.where(stable:, description:, amount:).order(id: :desc).first
      return unless transaction

      ActiveRecord::Base.transaction do
        Account::Budget.where(stable:).where("id > ?", transaction.id).update_all("balance = (balance + #{amount * -1})")
        transaction.destroy
        stable.total_balance += amount * -1
        stable.available_balance += amount * -1
        stable.save!
      end
    end
  end
end

