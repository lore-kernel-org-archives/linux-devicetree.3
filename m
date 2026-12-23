Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010002;
	b=u2ay0br+TuEMo8fjfFjXQwc3lF9SWiD1xN/hfG/G71iDqAqjI7pZYbfYePNj4Sssb5a4
	 +YW4zNRIV9JZmW+zrKLPWRsHqpO0tmmFQifg1rdYEcN/0GNVephrz2bU6sa+N4WUIW1jv
	 Fs5dEUU+JB+6qUtLY3XGlcSj8VRVadquQuZHD+yg6Gidg8deufjZhYT54Lws3gNlTmadu
	 r/BUcevujTY765APgmH0UCmGLOW5REZt2gd1qEf/mLjQcP0+rLSpQ7T74xkrY/9/1isRJ
	 VBAtt8XtsmOGu1SCRAEUqdZp3NIo0n6WyPiYwabVk8Wp2yGU6NGO+x9YK3muMr5l1oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3r3KDeQ2KcI17deiFcaH/xtjuqn+R4Sfaf5mfz/vI7M=;
	b=a0QkcpLJd6UgSZirLYvYS/Pgq27AaDKlGlT/Y/Gdg5NG4vqkjZetTO/Bk6TYqAuAhMUg
	 j/Bz+o7guPhLkUMAGOKZ7ldgfpYzFO9H/utBa50ev17i9QmGB/6YofMTsmshW41jyE3LP
	 quYhuF11MK3DW/qLlhu8a8oAUgsO1ifFBZYrsApG0j4nXKssXzoFhEuDRpxNt/mv6NFA8
	 gmu+lV9qU40ETAS0gQ2tU0wiDfHLtuzUmcg066hpR8LnJOmLb3BytG//sZJ+ZHMh3z+LI
	 EwRo9mCmn5XpfShCqGfEcoj9sl04WPXnA/ww/aCXr6CNbovgMju+4PFf8gVmlZUTCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3kZHAIq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394AF606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3kZHAIq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67421F000D9;
	Wed, 23 Dec 2026 07:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010001;
	bh=3r3KDeQ2KcI17deiFcaH/xtjuqn+R4Sfaf5mfz/vI7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A3kZHAIq500KeClxByOSClOahvyiQ5N/Hz7wS9ZmRPCOu/NZQgefhQb1EQI77gL5V
	 HVNEe6edx30bhb17O6hfbD3deUQ0FikKWbCOGZln8/vtYjK3FaGhzoyWvvx8GRy4Ao
	 QU26OqxdPscvQppitjJjZfNNRE+7Fn9NrEJ1+bnz9Mix3O966Jx4lyYl/+JJRk+psn
	 /Y+GoqhLq9JTBEWY8T6M63Qcf3/fHrev9StwJyhKabExat//VduUFkeJXKS8a9I///
	 EXcmA3FzWRCXkxxccMyEZruQ0BarMzikIO5Iw1LBu2zyd2QUjyJAbNP+PVeWfMCkT0
	 cMdJ6TUS90VQQ==
Message-ID: <sashiko-outbox-285701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 net-next 4/5] net: dsa: tag_yt922x: add support for
 Motorcomm YT922x tags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222071251.3430711-5-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222071251.3430711-5-kyle.switch@motor-comm.com>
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
Date: Wed, 23 Dec 2026 07:13:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: dsa: tag_yt922x: yt922x_tag_xmit() wraps skb->priority >=3D 8
  modulo 8
--

commit 11900555a60db120d9d495d9b78ced0d39dcc13a
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: tag_yt922x: add support for Motorcomm YT922x tags

This commit adds a DSA tag driver for Motorcomm YT922x switches and adds
Kyle Switch as a co-maintainer for the Motorcomm DSA driver.

> diff --git a/net/dsa/tag_yt922x.c b/net/dsa/tag_yt922x.c
> new file mode 100644
> index 0000000000000..f4dd736cb7f54
> --- /dev/null
> +++ b/net/dsa/tag_yt922x.c

[ ... ]

> +#define YT922X_TAG_PRIO_M	GENMASK(12, 10)
> +#define YT922X_TAG_PRIO_EN	BIT(13)
> +#define  YT922X_TAG_PRIO(x)	(FIELD_PREP(YT922X_TAG_PRIO_M, (x)) | YT922X=
_TAG_PRIO_EN)

[ ... ]

> +static struct sk_buff *
> +yt922x_tag_xmit(struct sk_buff *skb, struct net_device *netdev)
> +{

[ ... ]

> +	/*To fill in the case where the port index is not 0 */
> +	ctrl =3D YT922X_TAG_PRIO(skb->priority) | YT922X_TAG_FORCE_DST |
> +	       YT922X_TAG_PORTS(ports >> 1);

[Severity: Low]
Can passing skb->priority directly to YT922X_TAG_PRIO() silently wrap
priorities >=3D 8 modulo 8?

YT922X_TAG_PRIO_M is 3 bits wide, and FIELD_PREP() masks overflow bits
rather than clamping.  When skb->priority is 8 (or a TC classid like
0x00010000), YT922X_TAG_PRIO() encodes internal priority 0 with
YT922X_TAG_PRIO_EN set, demoting the packet to the lowest priority queue.

Mapping through netdev_get_prio_tc_map() when TCs are configured and
clamping to 7, as lan9645x_xmit() in net/dsa/tag_lan9645x.c does, would
avoid the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222071251.3430=
711-1-kyle.switch@motor-comm.com?part=3D4
