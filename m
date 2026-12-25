Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185219;
	b=n4dc/+meVK8geH/aAfoYnN0W8LJzN2LrHZSfo10gHr7QvuhccKFKb9P422R3CQOhIPdG
	 QNju47+gW8ACBDeSAdZJ9Bjor0LOMVTZ9lyexi4s4xUTFr8Lri2KeF7uLhRqQw8YGIIC+
	 JmQT07cYQ7gbJhyRNO8bMzk+ClsVyt+LD/scwf+HUv92XVPe7KwVc/7eo0uK0Zjt9465/
	 vd2Imp2Xym5SaZJsQs6c/qNsKROZcutfNlkNuCe48xoAP7sGUUzTnkmn0KpVWIx0v9eQM
	 200YzIxKYBHYtYyuw+g6/0t+x4bMGDP2bCdEzDJCLQNb9pgrj3VfGzFIkemdQNVxKDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h8cVG686PKBJ+D2Hq28LxitLLx2dBAAPKj5JDulQnFE=;
	b=5hV+nLVmG4+tfeJohxU9F8aHbZdPt2C1aEDUzB7V9XMc9RkHjFsEDplsFQE7kuyS1rxR
	 /RZOiQmSDwF8JeeamNxmQbh1M63/aiwmReAaGu1fjsp34PPWNREAM7jDUhnFfVP9TFYLy
	 LXbbI8YGpnwukMoFiNnx19/RlRXdQVWZcszukkhAesKf5AJWqF4Yq8/QZ3WKV89ihstiB
	 CyIIEguNKCu2wUdp5N/m4gW4H7qjP7q0le82xclNH6cTpRF52T4xZQDq/TJBl7BY32wU2
	 H1XIVMG111ZIeTN2CD1YUUzGBA2fWRJ1RBgtXnuLzejPFkBqxdiDKtSVhAcyLAu2N7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAIQ1b6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F62606A31F
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAIQ1b6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5481F000DA;
	Fri, 25 Dec 2026 07:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185218;
	bh=h8cVG686PKBJ+D2Hq28LxitLLx2dBAAPKj5JDulQnFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAIQ1b6Mn1/eBnUtoJFXTv+6aaSyMcEVQQ4X4n3TBuPJgjnbS1er9PSb4uN9QBPGZ
	 SYhRXhYG+9o3lvgS413Qp6SA1Fm1gMmCsBYtw/eXFwYioUbcUBb2nD5Hpfv2gBdpP/
	 suX6O4lJbBv4L79z9ykYpfhksUpbPZPO0vyZrg7sVTmZ9SxaP0PUh9xfxzOmk6R0f6
	 4iWlMTEHXIRAfA4y7AWCxtWy5sVSEeCG9/rPrY0R7LlzXxDXHtlPQa5fZbGoSKxxcx
	 QQBPyZRKpK7SRdbvOAJcBRenoKBMSNxnhwBv4zSxQwzQWTCa3Noz4MuCRy/qiZXMTu
	 i5lAJD82ydjVQ==
Message-ID: <sashiko-outbox-288017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/7] EDAC/versalnet: Wait for RPMsg endpoint
 initialization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shubhrajyoti Datta" <shubhrajyoti.datta@amd.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225065339.317471-4-shubhrajyoti.datta@amd.com>
References: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
 <20261225065339.317471-4-shubhrajyoti.datta@amd.com>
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
Date: Fri, 25 Dec 2026 07:53:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] edac/versalnet: lock-order inversion deadlock in rpmsg_remove()
--

commit 724b205e2336e3108c570d864592e763fbbf7a69
Author: Hayden Rinn <haydenrinn@microsoft.com>

EDAC/versalnet: Wait for RPMsg endpoint initialization

This commit adds a completion to wait for RPMsg endpoint creation during
probe, a ready flag to drop early DDRMC events, and ept_lock to serialize
RPMsg endpoint access across mcdi_request(), rpmsg_probe(), and
rpmsg_remove().

> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 9f74d1ab94460..fd1372e33ac1e 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c

[ ... ]

> @@ -803,8 +838,11 @@ static void rpmsg_remove(struct rpmsg_device *rpdev)
>  {
>  	struct mc_priv *mc_priv =3D dev_get_drvdata(&rpdev->dev);
> =20
> -	rpmsg_destroy_ept(mc_priv->ept);
> -	dev_set_drvdata(&rpdev->dev, NULL);
> +	scoped_guard(mutex, &mc_priv->ept_lock) {
> +		rpmsg_destroy_ept(mc_priv->ept);
> +		dev_set_drvdata(&rpdev->dev, NULL);
> +		mc_priv->mcdi->ept =3D NULL;
> +	}
>  }

[Severity: High]
Can calling rpmsg_destroy_ept() under mc_priv->ept_lock cause a lock-order
inversion deadlock?

Under CONFIG_PROVE_LOCKING this triggers a circular locking dependency splat
on probe followed by remove, and it can deadlock if rpmsg_remove() runs
concurrently with an active MCDI request and response:

CPU0                      CPU1                      CPU2
----                      ----                      ----
lock(&mc_priv->ept_lock)
                          lock(&ept->cb_lock)
                                                    lock(&mcdi->iface_lock)
lock(&ept->cb_lock)
                          lock(&mcdi->iface_lock)
                                                    lock(&mc_priv->ept_lock)

 *** DEADLOCK ***

CPU0: rpmsg_remove() -> rpmsg_destroy_ept() -> __rpmsg_destroy_ept()
CPU1: rpmsg_recv_single() -> rpmsg_cb() -> cdx_mcdi_process_cmd()
CPU2: cdx_mcdi_cmd_work() -> cdx_mcdi_send_request() -> mcdi_request()

Clearing mc_priv->mcdi->ept under mc_priv->ept_lock and calling
rpmsg_destroy_ept() after releasing the lock would avoid the cycle and keep
this patch safe for bisection and standalone stable backporting.  Note that
commit "EDAC/versalnet: Fix potential NULL pointer dereference in RPMsg
callback" later in this series removes rpmsg_destroy_ept() from
rpmsg_remove().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225065339.3174=
71-1-shubhrajyoti.datta@amd.com?part=3D3
