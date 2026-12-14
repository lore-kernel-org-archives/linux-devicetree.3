Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230813;
	b=f5RVfjTqmbH46nZh9oHjQn7h5WBMIkykc66kJ/czrDQbs2dcB+PKBSqZyF0+GHaho0pp
	 /ElsvIXpLSl3E8Da/TpjIOdKzed++vvNXdJbqGpEduzmB+PmqNc/AsyjxKwM+NT8zn14r
	 eOveHEPioe5ntwL9csEQN4Q2veapphak/sOmsb5hpjRKVSjZdUW8kUhlK9PE+kA/qRtrC
	 Aa2oW+7kDJbylZYlorbdBdWlxtkyHGXrCA6Vhl9UngEttVX+gc1RK4FyEpGu1BpQlBBZr
	 ctWGhLt4tjitSkJ2M8ArVGmk1Ddxs+BadzUvHrRS1BTgnhruLUpgAx9NbdMXU86VyoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aN4qVHVsne4vdYsnY97ksz2+rcJOrmwkqPDSA6Q7/tY=;
	b=S2NkVrVrTcmP/mUD6kORHPG/uzd8q5U0mn1xiYN+1FNE7L/M8J/SWDhRDiBwAYlHUvoG
	 zHFAm0f8LQFZ3JNkCj7xa4vyUgPDHOeNW4/zFruNI3izgF0mO2YnSGqgspzu9xAd73Z5p
	 Ssg67D84ZvT6a1FzPOonLPFjgl6/9FGHCNbRgVWbDWJC0yUhTMF0UjFcvrsNZ6ZSxYCck
	 1juaeAdmoVuTCgXNzX3XLDCnXTlzAXBiDAlBRvZ/39oAsK9yzroLln6eA9VkbS5fzn+iy
	 Ek3yW7Vc+54aYRNqMOZ7mQOKbBbgc2YqeAsllhz4CrY/4HqZR8rAx0gZsIdLYHuvYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVJnLdM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AFD606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVJnLdM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C5D71F00936;
	Mon, 14 Dec 2026 06:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230813;
	bh=aN4qVHVsne4vdYsnY97ksz2+rcJOrmwkqPDSA6Q7/tY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SVJnLdM7ri00sPkEI1b6ELXE5gS/oYKPncLPbV45x5FKLubLF5Je1Hcq9RWBwR5Dn
	 6/e0mthR+n6nRrkklrfD1s/ubMc68wN3iEpG4JRcs9RXaBXOQg/IBx8vCIgZOLudDJ
	 /Pf2POneyJl1xIaF9Ls74ZtQTaKKoXylrw1YVLPGt3ySyHP3nNtH8e0V4XgTGU9S+m
	 SEusUK9GvRyaqoQITUbsttS+OMosOelOTTUiIqU9o6hRmG6X3qHSfcIaRqlNMwhaMx
	 B5xCuRKUQfquS/oA0eAZi6QviYoNJ0l1MRJJy0M7qrlLJgusL/vz+/E9L/Lsfz1c4G
	 kGftk3utzI/Wg==
Message-ID: <sashiko-outbox-267931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/12] mailbox: th1520: properly handle sending NULL
 message
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-9-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-9-248d1d2eb083@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 06:46:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mailbox: th1520: zero INFO0 for NULL message breaks
  MBOX_TXDONE_BY_IRQ
- [Medium] mailbox: th1520: stale MBOX_TXDONE_BY_POLL and busy mutation
  in xlate
- [Low] mailbox: th1520: missing Fixes trailer for NULL dereference fix
--

commit 7029b3e57cbe8deedbcebbd88d5cdacea1294049
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

> mailbox: th1520: properly handle sending NULL message
>
> Currently the send_data callback calls th1520_mbox_chan_wr_data(), which
> dereferences the data pointer.
>
> However it's possible for the mailbox client to send a NULL pointer as
> the message.
>
> Substitute NULL messages with a all-zero dummy message.
>
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>

[Severity: Low]
This fixes a NULL pointer dereference in th1520_mbox_send_data().  Should
this include:

  Fixes: 5d4d263e1c6b ("mailbox: Introduce support for T-head TH1520 Mailbo=
x driver")

> diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-t=
h1520.c
> index 78b9ff81c4a8d..578fd989a4d0a 100644
> --- a/drivers/mailbox/mailbox-th1520.c
> +++ b/drivers/mailbox/mailbox-th1520.c
> @@ -278,6 +278,10 @@ static irqreturn_t th1520_mbox_isr(int irq, void *p)
>  static int th1520_mbox_send_data(struct mbox_chan *chan, void *data)
>  {
>  	struct th1520_mbox_con_priv *cp =3D chan->con_priv;
> +	u32 dummy_data[7] =3D { 0 };
> +
> +	if (data =3D=3D NULL)
> +		data =3D &dummy_data;
> =20
>  	th1520_mbox_chan_wr_data(cp, data, true);
>  	th1520_mbox_chan_rmw(cp, TH_1520_MBOX_GEN, TH_1520_MBOX_GEN_RX_DATA, 0,

[Severity: Medium]
Can sending an all-zero dummy message break channels operating in
MBOX_TXDONE_BY_IRQ mode?

th1520_mbox_probe() defaults to MBOX_TXDONE_BY_IRQ, where the IRQ-ACK
protocol requires INFO0 to be non-zero to distinguish incoming messages
from TX ACKs:

drivers/mailbox/mailbox-th1520.c:th1520_mbox_isr() {
    ...
	if (chan->txdone_method =3D=3D MBOX_TXDONE_BY_IRQ) {
		/* info0 is the protocol word, should not be zero! */
		info0_data =3D th1520_mbox_chan_read(cp, TH_1520_MBOX_INFO0, false);
		incoming =3D info0_data !=3D 0;
	}
    ...
}

When a client sends a NULL message on an MBOX_TXDONE_BY_IRQ channel, a
peer ignores INFO0 =3D=3D 0 and never sends the INFO7 TX ACK.  Because
msg_submit() sets chan->active_req =3D NULL (not MBOX_NO_MSG), blocking
callers time out with -ETIME and non-blocking channels wedge.

If NULL doorbells are only valid with MBOX_TXDONE_BY_ACK, should
th1520_mbox_send_data() reject NULL data with -EINVAL when
chan->txdone_method =3D=3D MBOX_TXDONE_BY_IRQ?

[Severity: Medium]
Can th1520_mbox_xlate() from commit "mailbox: th1520: add support for
client-side ACK" leave chan->txdone_method stuck at MBOX_TXDONE_BY_POLL
and crash msg_submit() after th1520_mbox_send_data() returns?

When a TH1520_MBOX_LOCAL_POLL_ACK channel is released or fails
startup(), mbox_clean_and_put_channel() resets MBOX_TXDONE_BY_ACK to
MBOX_TXDONE_BY_POLL.  A later request without that flag never restores
MBOX_TXDONE_BY_IRQ:

drivers/mailbox/mailbox-th1520.c:th1520_mbox_xlate() {
    ...
		if (flags & TH1520_MBOX_LOCAL_POLL_ACK)
			chan->txdone_method =3D MBOX_TXDONE_BY_ACK;
	} else {
    ...
}

Because th1520_mbox_probe() only sets txdone_irq =3D true, poll_hrt and
poll_hrt_lock are never initialized and ops->last_tx_done is NULL.  On
the next send, msg_submit() enters the MBOX_TXDONE_BY_POLL path and
starts uninitialized poll_hrt, crashing with a NULL pointer dereference.

Additionally, because mbox_request_channel() calls of_xlate() before
__mbox_bind_client() checks chan->cl, a conflicting request for a busy
channel overwrites the live channel's remote_polls_ack and txdone_method
before failing with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mailbox-th=
1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn?part=3D9
