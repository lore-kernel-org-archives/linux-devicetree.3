Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231014;
	b=XJS4YiGiLPhACIXU4R/NoMW/0mKDZcQCne5vYtqE2m9ZdqeVnwQKDlI75CKcATWfE074
	 167jBJcj56+cLd4vyBN8GsaiTtWFudj4Bq59Q/pykowzC4nGSxUdUzkm1JDrAKwlqkwal
	 suylAfIRxrKfN2L3zq/f63X6qcqHi/x+4oo+1MsgW8wazQoVhfU2Hp006e1chIkrcZUyu
	 FEQYb81sGfqvtRZyat2KkGKfbjuhlfsASi2L8d6fBA28wIv109ypmd+9mg6IE1+P0J08d
	 oiAsg+XqlHBcSvAsz8Pe1pT14AYa2Ozr+umCMLD/gOWGHFudAOovMY9EtbwbRb/O+qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SDK86BYWcPD26YQtxPtRHcKCK82CuJ8qdwhs7Hp7S6M=;
	b=r9EeNNBNCPVgtQe7ej0MDHvM+6LIcS+L3C67i8TIbjx+iP3BmDkzkjDe661xf6i1U6qi
	 A6fvXjM2B8uHgrFRbyu1+iGBE6mNIoqdbMcQaMgjozzdhz8GTez/U7zpz61JLaS4VPN+b
	 9dhOTRI9TW+xrDe1eYdPW4gX5IZL60FnRQFPMHhJclxsYEwj7hvrA5FHlDizS5UZSbqvn
	 n7Da5CbU1AB7GDDdH8Dq88RiUzV2bgmmLKw0J0ysBYAlWWdasaRR8OMVh+feBuZ32Q4ci
	 ncu5ATVXwZXFbkvZ3sRWtW1SniA/GSf1gopPosodSpBm39vrpfJ9tMllGZ6hMz9VCCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUprqOJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B9D606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUprqOJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760A81F01563;
	Mon, 14 Dec 2026 06:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231014;
	bh=SDK86BYWcPD26YQtxPtRHcKCK82CuJ8qdwhs7Hp7S6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hUprqOJyAu/+qTUE7HWDlEY+GIfuZyQtJ3Y+f9d8hCd7uIW/tGIG6JJpwz6ImOmwo
	 EecYI7wjuCTuKEDsslYPhfxlp+IHCPpMKLaae1J+rN3izKeA0ngreUfn9sCeN0C5J5
	 U0PX6XzTB3b/aWYhq4g75MieHYg6aRio9yUafMQmyaDCUWQtdKUmkBy3SlonQJee1j
	 KrZbl1vUm4zH07+/hHknaOjsdUWQkgn7qAtRxLvk1snmEb7QWUcxmHjnlAOCn6lxuV
	 vGH1jau0FtaHv6H7JoPvEtdm9x+vAwD6qrLEu/c3WqqMs5qUenFNe6c+E00ZqydsTu
	 /dlE8wlAhyxsw==
Message-ID: <sashiko-outbox-267938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] mailbox: th1520: add support for Zhihe A210 AP
 mailbox
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-11-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-11-248d1d2eb083@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 06:50:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mailbox: th1520: hardcoded 4-mailbox topology breaks 2-mailbox
  Zhihe A210
- [Medium] mailbox: th1520: th1520_mbox_xlate() corrupts txdone_method
  to POLL
- [Medium] mailbox: th1520: lockless channel state race in
  th1520_mbox_xlate()
--

commit f1abeec1832c6cb32b79303546a979d49e39b4e9
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

mailbox: th1520: add support for Zhihe A210 AP mailbox

This commit adds the Zhihe A210 mailbox ICU indices and registers the
zhihe,a210-mbox-ap compatible string in the TH1520 mailbox driver.

> diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-t=
h1520.c
> index 323790502b424..c0fa2ffd0fe0c 100644
> --- a/drivers/mailbox/mailbox-th1520.c
> +++ b/drivers/mailbox/mailbox-th1520.c

[ ... ]

> @@ -557,8 +560,13 @@ static const struct th1520_mbox_driver_data th1520_c=
910t_data =3D {
>  	.idx =3D TH_1520_MBOX_ICU_KERNEL_CPU0,
>  };
> =20
> +static const struct th1520_mbox_driver_data a210_ap_data =3D {
> +	.idx =3D A210_MBOX_ICU_AP,
> +};
> +
>  static const struct of_device_id th1520_mbox_dt_ids[] =3D {
>  	{ .compatible =3D "thead,th1520-mbox", .data =3D &th1520_c910t_data },
> +	{ .compatible =3D "zhihe,a210-mbox-ap", .data =3D &a210_ap_data },
>  	{}
>  };
>  MODULE_DEVICE_TABLE(of, th1520_mbox_dt_ids);

[Severity: High]
Can zhihe,a210-mbox-ap probe and suspend safely when the driver still
hardcodes TH_1520_MBOX_CHANS (4)?

A210 only has two mailboxes, but struct th1520_mbox_driver_data only stores
idx.  th1520_mbox_probe() still requires four clocks (clk-local and
clk-remote-icu0..2) and three remote MMIO regions (remote-icu0..2), so
probing a 2-mailbox Device Tree fails unless nonexistent clocks and MMIO
ranges are fabricated (thead,th1520-mbox.yaml has the same 4-clock/4-reg
requirement).

th1520_mbox_probe() also sets priv->mbox.num_chans to TH_1520_MBOX_CHANS,
letting th1520_mbox_xlate() accept nonexistent channels 2 and 3.  On
suspend and resume, th1520_mbox_suspend_noirq() and
th1520_mbox_resume_noirq() access all four priv->local_icu[] slots, which
reads and writes past the end of the devm_ioremap() mapping if A210's local
region is sized 0x2000.

Parameterizing the mailbox count in struct th1520_mbox_driver_data and using
it in probe, xlate, suspend/resume, and the DT binding would avoid all of
these mismatches.

[Severity: Medium]
Does th1520_mbox_xlate() leave chan->txdone_method stuck in
MBOX_TXDONE_BY_POLL after a TH1520_MBOX_LOCAL_POLL_ACK client releases a
channel?

This was introduced earlier in the series by commit "mailbox: th1520: add
support for client-side ACK".  th1520_mbox_probe() sets
priv->mbox.txdone_irq =3D true and leaves txdone_poll false and
ops->last_tx_done NULL, so mbox_controller_register() never initializes
poll_hrt or poll_hrt_lock.  When a channel with TH1520_MBOX_LOCAL_POLL_ACK
is freed via mbox_free_channel(), the mailbox core resets its mode to POLL:

drivers/mailbox/mailbox.c:mbox_clean_and_put_channel() {
    ...
	if (chan->txdone_method =3D=3D MBOX_TXDONE_BY_ACK)
		chan->txdone_method =3D MBOX_TXDONE_BY_POLL;
    ...
}

Because th1520_mbox_xlate() never restores MBOX_TXDONE_BY_IRQ when the flag
is absent, re-requesting that channel without TH1520_MBOX_LOCAL_POLL_ACK
(with cl->knows_txdone false) and calling mbox_send_message() ->
msg_submit() locks the uninitialized poll_hrt_lock, starts the
uninitialized poll_hrt, and calls NULL ops->last_tx_done in
txdone_hrtimer().

[Severity: Medium]
Can a duplicate mbox_request_channel() race with th1520_mbox_isr() and
corrupt an active channel's ACK mode before failing with -EBUSY?

Earlier in this series, commits "mailbox: th1520: acquiring remote ACK
polling info from flags" and "mailbox: th1520: add support for client-side
ACK" made th1520_mbox_xlate() write con_priv->remote_polls_ack and
chan->txdone_method without checking chan->cl or holding a lock.
mbox_request_channel() invokes of_xlate() before __mbox_bind_client() checks
whether the channel is already bound:

CPU0 (second client)              CPU1 (<hardirq>)
mbox_request_channel()
  th1520_mbox_xlate()
    con_priv->remote_polls_ack =3D ...
    chan->txdone_method =3D ...     th1520_mbox_isr()
                                    reads chan->txdone_method
                                    reads cp->remote_polls_ack  <-- data ra=
ce
  __mbox_bind_client()
    chan->cl !=3D NULL -> -EBUSY

Even after the second client gets -EBUSY, the live channel's
remote_polls_ack and txdone_method remain overwritten.  Checking chan->cl
(or deferring the state update until the channel is bound) would prevent
modifying an active channel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mailbox-th=
1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn?part=3D11
