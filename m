Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416251;
	b=OHPhZ21Vmsi6DVEwYafeauw74mQvXTemGsrosVaiKqsoq1m02AA0iJUyEamZfyZBJqAC
	 zny+9KFNqql/NmIarbtend7eM+TMGqyFAgqgciJNMohLxc5276g2Sn8dbiozXIqkTP677
	 PTwdIXZwdpBdx7h5y3y1XS6qvmiwa1DsZTd/RWiEMN035paMIlx8uMFKmGqlmLRkYDutc
	 jkhm5nB2oujpw4AjeU6ayH23wgtX2Eb4atsb1MgzszC8XiORxr22YbZQI5IeOBi6PKkYC
	 T6cTGoXsZxubxaMILO6hxFzu+3eOp1sMRh9ZQ3mXNusR0DztEDLpApvrpDATaVotYlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416251;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l3Owp9LYG5SBBClc0e+C5VpOkN+1pKHx66QoTc/QS/s=;
	b=1voafOauN73nwn5uvyeMV5IK+MumI/le5r5TSWtC3dPkKHfaeozkDjkCdXFU1uEFX1A1
	 vJ1YZeL0Vv1zx0sYMdNcJgFXx+XX9IWpihLbFiv9+fwdggmS/nsxZ2zKaQ6JavcYAYAsS
	 fdbcXsclgSpn89F9OYwzRWtXRDjrOq3cyf+ASdY5Uz+FeMfh5TU4YK0OGdUb0ShEGCGfm
	 mSX6N5ws1x606algscid2PTz+XiTZvYuNQsqhThcT1PwynYH9zD03ZaStgARjcpIWP8+4
	 RwK0UhYU7x0bSWSQctwTFwJz5a2JVDp0FoQoDTsvvGJajn1JATvt0SYd2VSkiZ6/0Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axwTZZ8q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2778C606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axwTZZ8q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDF8B1F00936;
	Wed, 16 Dec 2026 10:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416251;
	bh=l3Owp9LYG5SBBClc0e+C5VpOkN+1pKHx66QoTc/QS/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axwTZZ8qAURuscAGnEyKZfG0iL7zVR27dXoxfvwQV1JrSKVxCdu+Kgk4nBbnE6whE
	 YCQPd22GPFkpmiC5WX3wNt4lhDVtNSTMYej3fqxYSGQj6NBivaPDm47UoQxMjeCA6U
	 ewNb0ifEa4cRpVcMTZIJt9vAjCyXhHImdWQJMY92wW3+OzAZJBHFxeMXHHKqYP+t0k
	 c1RowEAhSlj60vI3IXtxIvvHSOlej/6Ica6Mh+aQQn+4UlMxMe0ZoQpDhZqLZnr+GA
	 CReMJi4DTFHVzRm8Ya3NO6oquIL0RcU+xoTrau5XTMyo5iLUCMAOx6SE6z3pqDPcg5
	 s1IW7Sv48pxGA==
Message-ID: <sashiko-outbox-272727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216100435.56135-2-paul.cercueil@bootlin.com>
References: <20261216100435.56135-1-paul.cercueil@bootlin.com>
 <20261216100435.56135-2-paul.cercueil@bootlin.com>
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
Date: Wed, 16 Dec 2026 10:17:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mailbox: marvell-mhu: missing IRQ sync in mrvl_mhu_shutdown()
--

commit a45f655e6d4315bfb6c8c5b44ed59999a3677f32
Author: George Cherian <gcherian@marvell.com>

mailbox: marvell-mhu: add Marvell MHU driver

This commit adds a mailbox controller driver for the Marvell Message
Handling Unit on OcteonTx and OcteonTx2 platforms, exposing a single
channel between the AP and SCP.

> diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.c
> new file mode 100644
> index 0000000000000..b7aec176ce813
> --- /dev/null
> +++ b/drivers/mailbox/marvell_mhu.c
> @@ -0,0 +1,212 @@

[ ... ]

> +static void mrvl_mhu_shutdown(struct mbox_chan *chan)
> +{
> +	struct mrvl_mhu *mhu =3D chan->con_priv;
> +
> +	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT_EN_W1C));
> +
> +	/* Clear any pending interrupt. */
> +	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
> +
> +	/* Flush PCI writes with a readq() */
> +	readq(mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
> +}

[Severity: Medium]
Can an in-flight mrvl_mhu_rx_interrupt() dereference a NULL chan->cl after
mrvl_mhu_shutdown() returns?

mrvl_mhu_shutdown() masks and clears the hardware interrupt and flushes
the PCI write, but does not wait for a running handler to finish.
__mbox_free_channel() then sets chan->cl =3D NULL, while
mbox_chan_received_data() dereferences chan->cl->rx_callback unchecked:

CPU0                              CPU1 (<hardirq>)
mbox_free_channel()
  __mbox_free_channel()           mrvl_mhu_rx_interrupt()
    mrvl_mhu_shutdown()             readq(...XCP_TO_DEV_MBOX_INT) !=3D 0
    mbox_clean_and_put_channel()
      chan->cl =3D NULL
                                    mbox_chan_received_data(...)
                                      chan->cl->rx_callback  <-- NULL deref

If CPU1 loads chan->cl before CPU0 clears it, the client can tear down its
state while rx_callback() is still running, causing a use-after-free.
Because devm_request_irq() enables the IRQ in probe before any client
binds, an interrupt arriving while unbound hits the same NULL dereference.

Requesting and freeing the IRQ in .startup and .shutdown, or saving the
IRQ number and calling synchronize_irq() in mrvl_mhu_shutdown() (using a
separate helper for the pre-IRQ mask in mrvl_mhu_setup_irq()), would close
this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216100435.5613=
5-1-paul.cercueil@bootlin.com?part=3D2
