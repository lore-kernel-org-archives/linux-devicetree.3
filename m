Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230598;
	b=E6Z2kiXaGtxHVWWS4GapxwY5kRBDdQa9ZFbU/cW2ewuxG5evzVFvWIJUpKStwi2ZrZmG
	 4ncTfuBV8/KO6tcdKMfimF4BoTl4BKdzUCD/Lrs2ILuZA8+kVV1TC4+HLk8feYxsa7ooB
	 V04FWOsFHj4W9FI32xwe7y/uV/Sm32fX0LDIZjzglyw7u3rFJYd/XD0xTUNKinlnZgZH4
	 44ntVQP9DOYMxB0PyvzLCbzmicAwEvrXh4pDajGp+BWyiDh4+0SS1a0GKW/wWtLg2p9BL
	 pHXjfTV2jujxWBNF6XdxCSKlYf4aORs3FTuTHJjbAg1OsAL/Cf5EYG5QySxVp4YegcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tn28nAFiHuxC1l9iSQClQeG5/Vin8ATBN8EMYzVgAqU=;
	b=DCOLtLDuaxsC6iouKhGy4B8QqBQjNjECqkr4SbXKVXvXrPWVJoZgN4YXfHV7OrfBC6J4
	 IYb8RSxZKOJtPZuMJOtQoQ1TJXDML7r7k6KZ4+pk0cGh1w+2HRyHkgh6QsrkJS5Wd3J3Q
	 iVOhIWEpgIac/jQq/i/dBNLk+2HJbXhvKAVvnWoJpjXja3tnO1cbhsk8bVNdcj4DKfYoh
	 WbuvqCWXe88bRM0kuv6wDA4PJMcTypPxIGjNsqoJF0IX+S0Pn0jEZpmQ0oqrClpxWePhC
	 YNUcBwAmqHnq83DgEWUZEGE+OKo69fEzTc1rD+dXJe8DFSCo092Qct6hzM5hJY5C6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7IUU0Wp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F76606A33C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7IUU0Wp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0D61F00936;
	Mon, 14 Dec 2026 06:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230597;
	bh=tn28nAFiHuxC1l9iSQClQeG5/Vin8ATBN8EMYzVgAqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k7IUU0WpQ1mBcQSrzoIE7Z/saczI5F7DxK1Enb5tbAQc3SUn6SzUdKwk0z57i5l4c
	 hpiPUKbkQqvW2SXlm/6fYdQkh9P9kPh6T7kbqykAVJpdT3i91lDQ5G70qPBQkl3aiZ
	 pJEg7vzpd2YXe+IUhRdIP9WT65MSKFPBGOdCFk/lohZqM3Khbb2mrdBNGYMyiod7RL
	 KaW1PSZRKlm8Az9XKklYSbklZtQAVIBU4NHYO4ILehkkMFxd7zjoOoWvTah/vpUjDU
	 JRnAP/EFkEY6f73BMwrM94j03uZB13ddwPeX/fDLRZztm63ru3+K6+iMSo+uc3enYD
	 0cGjCBlOdFmhQ==
Message-ID: <sashiko-outbox-267921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/12] mailbox: th1520: add support for client-side ACK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-8-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-8-248d1d2eb083@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:43:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mailbox: th1520: missing txdone_method reset leaves channel
  in POLL mode
- [Medium] mailbox: th1520: MBOX_TXDONE_BY_ACK set without checking
  knows_txdone
- [Medium] mailbox: th1520: th1520_mbox_xlate() corrupts busy channel
  before bind
- [Medium] mailbox: th1520: unlocked txdone_method write races with free
  and ISR
--

commit 7e8708f88ca674ad84918c3df23e65ccb75b94e2
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

mailbox: th1520: add support for client-side ACK

This commit adds support for client-side ACK handling in the TH1520
mailbox driver when the TH1520_MBOX_LOCAL_POLL_ACK flag is set, switching
chan->txdone_method to MBOX_TXDONE_BY_ACK and skipping INFO0/INFO7 checks
in the interrupt handler.

> diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-t=
h1520.c
> index 7df1b78252b54..78b9ff81c4a8d 100644
> --- a/drivers/mailbox/mailbox-th1520.c
> +++ b/drivers/mailbox/mailbox-th1520.c

[ ... ]

> @@ -388,6 +397,10 @@ static struct mbox_chan *th1520_mbox_xlate(struct mb=
ox_controller *mbox,
>  		flags =3D sp->args[1];
> =20
>  		con_priv->remote_polls_ack =3D !!(flags & TH1520_MBOX_REMOTE_POLL_ACK);
> +
> +		/* TODO: implement poll for non-knows_txdone clients */
> +		if (flags & TH1520_MBOX_LOCAL_POLL_ACK)
> +			chan->txdone_method =3D MBOX_TXDONE_BY_ACK;
>  	} else {
>  		/* Handle legacy device trees for TH1520 */
>  		switch (chan_id) {

[Severity: Medium]
Can releasing a channel leave chan->txdone_method stuck in
MBOX_TXDONE_BY_POLL?

When a channel with TH1520_MBOX_LOCAL_POLL_ACK is freed via
mbox_free_channel() (or fails th1520_mbox_startup()), the mailbox core
converts MBOX_TXDONE_BY_ACK to MBOX_TXDONE_BY_POLL:

drivers/mailbox/mailbox.c:mbox_clean_and_put_channel() {
	...
	if (chan->txdone_method =3D=3D MBOX_TXDONE_BY_ACK)
		chan->txdone_method =3D MBOX_TXDONE_BY_POLL;
	...
}

th1520_mbox_xlate() never resets chan->txdone_method to
MBOX_TXDONE_BY_IRQ when TH1520_MBOX_LOCAL_POLL_ACK is absent or in the
legacy 1-cell branch, and th1520_mbox_shutdown() does not restore it
either.  If a client with knows_txdone =3D=3D false later re-acquires the
channel, chan->txdone_method remains MBOX_TXDONE_BY_POLL.

Because th1520_mbox_probe() sets txdone_irq =3D true and leaves
txdone_poll =3D false with no .last_tx_done callback, poll_hrt and
poll_hrt_lock are never initialized.  The next mbox_send_message() then
locks uninitialized poll_hrt_lock and starts uninitialized poll_hrt in
msg_submit(), causing a NULL pointer dereference.  th1520_mbox_isr() also
treats TX ACK interrupts as incoming data and skips mbox_chan_txdone().

[Severity: Medium]
Should th1520_mbox_startup() reject clients that do not set knows_txdone
when TH1520_MBOX_LOCAL_POLL_ACK is configured?

__mbox_bind_client() only checks cl->knows_txdone when promoting from
MBOX_TXDONE_BY_POLL to MBOX_TXDONE_BY_ACK, so setting MBOX_TXDONE_BY_ACK
in th1520_mbox_xlate() lets a non-knows_txdone client such as
drivers/firmware/thead,th1520-aon.c bind silently.

Once bound, th1520_mbox_isr() skips INFO7 ACK handling, no polling runs,
and the client never calls mbox_client_txdone().  Every transmission then
stalls until tx_tout (-ETIME) in blocking mode, or wedges
chan->active_req until the TX ring returns -ENOBUFS.

Until polling is implemented, checking !chan->cl->knows_txdone in
th1520_mbox_startup() and returning -EOPNOTSUPP would fail early instead
of hanging at runtime.

[Severity: Medium]
Can a duplicate mbox_request_channel() corrupt an already-active channel
before failing with -EBUSY?

mbox_request_channel() invokes mbox->of_xlate() before
__mbox_bind_client() checks whether chan->cl is already set, and performs
no rollback on -EBUSY.  If a second caller requests a busy IRQ-mode
channel with TH1520_MBOX_LOCAL_POLL_ACK set, th1520_mbox_xlate()
overwrites chan->txdone_method and con_priv->remote_polls_ack on the live
channel.

That stops th1520_mbox_isr() from calling mbox_chan_txdone() and causes
TX ACK interrupts to be delivered as incoming data, while also poisoning
the channel state when the active client later frees it.

[Severity: Medium]
Can the unlocked write to chan->txdone_method in th1520_mbox_xlate() race
with mbox_free_channel() and th1520_mbox_isr()?

mbox_request_channel() calls th1520_mbox_xlate() under con_mutex without
chan->lock, whereas mbox_free_channel() does not acquire con_mutex and
updates chan->txdone_method in mbox_clean_and_put_channel() under
chan->lock:

CPU0                              CPU1
mbox_free_channel()
  th1520_mbox_shutdown()
                                  mbox_request_channel()
                                    th1520_mbox_xlate()
                                      chan->txdone_method =3D
                                        MBOX_TXDONE_BY_ACK
  mbox_clean_and_put_channel()
    lock(&chan->lock)
    chan->cl =3D NULL
    chan->txdone_method =3D
      MBOX_TXDONE_BY_POLL         <-- overwrites new mode
    unlock(&chan->lock)
                                    __mbox_bind_client()
                                      chan->cl =3D cl
                                    msg_submit()
                                      hrtimer_start(&mbox->poll_hrt, ...)
                                        <-- NULL pointer dereference

If CPU1 binds a client with knows_txdone =3D=3D false, chan->txdone_method
remains MBOX_TXDONE_BY_POLL and msg_submit() crashes on the uninitialized
poll_hrt_lock and poll_hrt.

Separately, th1520_mbox_isr() reads chan->txdone_method twice without
locking (before checking INFO0 and again before checking INFO7, along
with cp->remote_polls_ack).  A concurrent write of MBOX_TXDONE_BY_ACK
between those two reads during a TX ACK interrupt causes the ISR to skip
both paths after clearing TH_1520_MBOX_CLR, dropping the TX completion
and returning IRQ_NONE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mailbox-th=
1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn?part=3D8
