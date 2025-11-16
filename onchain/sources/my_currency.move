module coinbank_currency::my_currency {
    use sui::coin::{Self, TreasuryCap};
    use sui::coin_registry;
    use std::string;

    public struct MY_CURRENCY has drop {}

    fun init(witness: MY_CURRENCY, ctx: &mut TxContext) {
        let (currency, treasury_cap) = coin_registry::new_currency_with_otw(
            witness,
            6,
            string::utf8(b"KIRY"),
            string::utf8(b"Kiry Currency"),
            string::utf8(b"Demo currency for CoinBank challenge"),
            string::utf8(b""),
            ctx,
        );

        let metadata_cap = currency.finalize(ctx);

        transfer::public_transfer(treasury_cap, ctx.sender());
        transfer::public_transfer(metadata_cap, ctx.sender());
    }

    public fun mint(
        treasury_cap: &mut TreasuryCap<MY_CURRENCY>,
        amount: u64,
        recipient: address,
        ctx: &mut TxContext,
    ) {
        let coin = coin::mint(treasury_cap, amount, ctx);
        transfer::public_transfer(coin, recipient);
    }
}
