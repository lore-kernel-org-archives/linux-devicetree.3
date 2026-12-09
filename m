Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827078;
	b=DN8yRtSnLYuRmxXir63NwPlA6zzvla2OBPGZ4sSqSjgoNpsbCapefDEMY3y5bSM6EfAm
	 I4ZN1pegnQ64emVgJlZMU4oDjT6QJZk82CRv+ZhJyC4RQSvmrd1LS489G5O5+XBaZRbw1
	 7F8VPueKn1FRuDCeZxCRU1vVS3uoq1Jq3y/URiFrOIG6hC/kQ7vz7c0RrnvhDedxkrCA8
	 LltrGTOaf5C9iMkF4bklZmEEYA3yiI8Jl+qEOokuEBI4b42dV3qzzALzm87mo+2ppFrFl
	 6G1WHTC8fjLEDVbll8gV5EYlwhegyALItyseMjyZXja1wdwYdJuNE6JFPG3nCV021lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sBACRcv2M5GRTtY3qNd4fG9pxkfjlzGbyUdsVZl96k8=;
	b=CWd5BTzaOrjfXZjNLU/LrVeplbIPdGeO6lTZgslMq5xA3gh0pHppGoyRfiGArsaZPl8K
	 F1oGbLVMya/IffvmoIokZysucTrQzcpFV77RTg6tbcbpAxTQ/ezc5iW7tsQTHSXqqqA2P
	 B4Y+WiPxm3FF5rsqgjxdolZS9ol5hU6KhqGUOXqYxiteeJUt/qL6U1VcvxMntLobcbP5w
	 akAaTKX7xRmL6GTkFvEpf9MYbhxAvWbRm3MyH3avSjJW+phjY+tMLGIX+6m2HZNO8xitV
	 a2JpcHsJZvbQ+NIBbLGyJV6LQcXFRm3h2d9ySaiQZvKBRefBL3IlXRVtwxcyRK7dXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ3qatau;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528F7606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ3qatau
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015451F0092B;
	Wed,  9 Dec 2026 14:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827078;
	bh=sBACRcv2M5GRTtY3qNd4fG9pxkfjlzGbyUdsVZl96k8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gZ3qatauLulO1pyY5hxZpPLF8e3M2HV6k/kkeZTNS57dCYIYLFB9wA6JKQe2+labC
	 z61GmItzEtCdFpS8dBhZu755Gi3kDOdzEGzsRuXVuQbKcJE7ZBnu6Cm+l1RMY1kAAq
	 2O9NdJt15jycxTTW18RuAEyXP/T22zQ9VLjuIWms3txzq9LJPpviWh3TleTwDoef9o
	 yyBWeHTXm4vOKcbTTEyYp9cBO7AVHnI1IiZuBTtvTrJmnjEDj+Q3opoV8zgVinFzmb
	 bJdp6hn215JxzYwhI6MGwGOH/avfdWxBuNlN5wQOfIeADO/DBEqh4dzLttkYpClZuB
	 CM/6fmbyPnjqA==
Message-ID: <sashiko-outbox-258931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 01/15] net: phylink: make PCS phylink
 instance access RCU protected
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-2-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-2-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:37:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phylink: unconditional synchronize_rcu() in
  phylink_destroy()
--

commit d514d1fe4e6ea4eb6590ffb43d2080de12a6c9fc
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: make PCS phylink instance access RCU protected

This commit protects the phylink pointer in struct phylink_pcs with RCU,
updates phylink_pcs_change() to dereference it under rcu_read_lock(), and
clears it followed by synchronize_rcu() in phylink_destroy().

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 6f5af388210db..2a29c283f1cd4 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -2157,6 +2158,16 @@ void phylink_destroy(struct phylink *pl)
>  	if (pl->link_gpio)
>  		gpiod_put(pl->link_gpio);
> =20
> +	if (pl->pcs)
> +		rcu_assign_pointer(pl->pcs->phylink, NULL);
> +
> +	/*
> +	 * Unconditionally wait for readers that may have obtained this
> +	 * phylink through a PCS while phylink_major_config() was clearing
> +	 * the association.
> +	 */
> +	synchronize_rcu();
> +
>  	cancel_work_sync(&pl->resolve);
>  	kfree(pl);
>  }

[Severity: Medium]
Can this unconditional synchronize_rcu() cause multi-second stalls during
multi-port switch teardown and probe error unwinds?

phylink_destroy() waits for a non-expedited RCU grace period on every call,
even when pl was never assigned to pcs->phylink in phylink_major_config().
In sparx5, sparx5_destroy_netdevs() calls phylink_destroy() sequentially for
up to 65 ports on remove or probe unwind, causing O(N) grace-period stalls.

Tracking whether pl was ever published to pcs->phylink and pairing
start_poll_synchronize_rcu() on detachment in phylink_major_config() with
cond_synchronize_rcu() in phylink_destroy() would skip the wait when no PCS
was bound or a grace period has already elapsed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D1
