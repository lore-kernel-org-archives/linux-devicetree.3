Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230427;
	b=irBUMetS0S57dhc5UOBFzy6iZjWDQDL9dE6NHwWBmBd9du61AaeVSM+hKqd3evGNZPy4
	 8MibwOsbN+buw9zmITohX10B9YGzGLcVJfO5L2sTTqhnjjl5wl1EWdXXcER/4PRufcKGn
	 6fYOqG+EjylRjNghExOm8Nus/n2zU25E+9tKJBB5uSfHk/W+8WoWlRRDOHpTQp1IsOCrj
	 L8swAjz64lBDoEdWWfqueM0D4UhYE/WR6OfK3Gzx7a8illndV/AWUgc1Cg1d9DBxVwMQ9
	 z0Ng228R1+caRQyqAjfR1wVAKMZi3Y+LPqDP5Ejb6yj8JPUTODW93yYJEgRJcTF1WBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TwmY5biab26dkhS2Cc5xUvU7CaJKlZJ2/Pj1YdHvV4o=;
	b=snwVohntVaN/7DW3GYIZlQC+j6j1MH7Gv6EqPNj/qOeHVunOVIsSkXhvbYbre7BwlmQC
	 ewnQRdhRofSL0iDGi8NnKKC6O1DMesHxV7wswKVZNzZF7qubgXzCy8eKU4QPF4q4bdpSR
	 rOavNPfD+rxBqRvOI95upBwa9zaQb1IfwRL35Nf3X7PXLt+2pAuZ+m7erMQk44Tkb2ReX
	 kvEEaVNTEnW2HnwzApjgFuFTBQeQD/7Q5e9iKJHFVOFyQY6vbDGQ1yQ6GhU6hg9+PlmcU
	 CncmYst5JR1gwo2iyQLA0iSd75ajFaEB5RadB8zVyOIfto8QKp+ycQWPvXY0BCQk2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pdku4WR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CA8606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pdku4WR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29FE1F01563;
	Mon, 14 Dec 2026 06:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230426;
	bh=TwmY5biab26dkhS2Cc5xUvU7CaJKlZJ2/Pj1YdHvV4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pdku4WR3WPmYWpySui+QH0lDvYWKvcKCPTg4yvteiHjXeTZr1henUa2kGmhpSD2bL
	 JvbV8hV8NQ7oo9BwtfeTtDoQHfpyPaaLSVJbHVBQusLEcs2vOTdjz3R3OlmDRiwS/w
	 P6OThZW5kUf2Z2duzPEhUmhf0tujY/zs0mNaJ5BTLB0/9GgblEKgu3qG0uuflC+Bp5
	 n80rofrHYo/C/ZeoVdsgOfTJiv793OVfz+EgI9qvfEjH2OyGlJVNCpmiPH+lDWu3vt
	 TP7gUHF2o9JLCZbZxMVMel+kIswWKUUrwVlgKbqJgugj8OnP8wc6YQd4LMDkPZ8skz
	 v5kXdvf+2sZAQ==
Message-ID: <sashiko-outbox-267915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/12] mailbox: th1520: acquiring remote ACK polling
 info from flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-7-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-7-248d1d2eb083@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 06:40:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mailbox: th1520: th1520_mbox_xlate() races and clobbers
  remote_polls_ack
--

commit fc735d4c8517ab95924acc304c545e428e6096c1
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

mailbox: th1520: acquiring remote ACK polling info from flags

This commit parses an optional second mailbox specifier cell in
th1520_mbox_xlate() to determine whether the remote CPU polls for ACKs,
falling back to the hardcoded TH1520 channel IDs when only one cell is
present.

> diff --git a/drivers/mailbox/mailbox-th1520.c b/drivers/mailbox/mailbox-t=
h1520.c
> index 2bd45234d0bfa..7df1b78252b54 100644
> --- a/drivers/mailbox/mailbox-th1520.c
> +++ b/drivers/mailbox/mailbox-th1520.c

[ ... ]

> @@ -356,27 +358,50 @@ static struct mbox_chan *th1520_mbox_xlate(struct m=
box_controller *mbox,
>  					   const struct of_phandle_args *sp)
>  {

[ ... ]

> +	chan =3D &mbox->chans[chan_id];
> +	con_priv =3D chan->con_priv;
> +
> +	if (sp->args_count =3D=3D 2) {
> +		flags =3D sp->args[1];
> +
> +		con_priv->remote_polls_ack =3D !!(flags & TH1520_MBOX_REMOTE_POLL_ACK);
> +	} else {
> +		/* Handle legacy device trees for TH1520 */
> +		switch (chan_id) {
> +		case TH_1520_MBOX_ICU_CPU1:
> +		case TH_1520_MBOX_ICU_CPU2:
> +			con_priv->remote_polls_ack =3D true;
> +			break;
> +		default:
> +			con_priv->remote_polls_ack =3D false;
> +			break;
> +		}
> +	}
> +
> +	return chan;
>  }

[Severity: Medium]
Can this overwrite con_priv->remote_polls_ack on an already-active channel
and race with th1520_mbox_isr()?

mbox_request_channel() calls mbox->of_xlate() before __mbox_bind_client()
checks chan->cl and returns -EBUSY.  A second client requesting an
already-bound channel therefore overwrites con_priv->remote_polls_ack
before failing:

CPU0                          CPU1 (<hardirq>)
mbox_request_channel()
  th1520_mbox_xlate()
    con_priv->remote_polls_ack =3D ...
                              th1520_mbox_isr()
                                if (!cp->remote_polls_ack)  <-- data race
  __mbox_bind_client()
    chan->cl !=3D NULL -> -EBUSY

This leaves the active channel permanently in the wrong ACK mode, either
suppressing TH_1520_MBOX_GEN_TX_ACK interrupts or sending spurious ones to
a polling remote.  A concurrent request can also race with an in-flight
th1520_mbox_isr() during mbox_free_channel() before chan->cl is cleared.

Checking chan->cl under chan->lock with spin_lock_irqsave() in
th1520_mbox_xlate() and returning ERR_PTR(-EBUSY) when already bound would
prevent both the corruption and the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mailbox-th=
1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn?part=3D7
