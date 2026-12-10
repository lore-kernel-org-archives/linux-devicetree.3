Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875790;
	b=y3S50bqIdb82UKNzytgc2LnRg+5DbKb1XVyJS44FRRAgWY5gkqKgaGFuzfgjEVbguuwS
	 +Ry8dMQviuNND30Yq0I5G7OJDbxeVC2kgPO38fi2g0arPGnBUHNCNSpp97G7B3ak3pIB8
	 41qvG7ZOYc713vj0SxCV8Z58yNs4nkg5JYLEgLrTsgJQA6gHowQyrJCLsIidVuD+ELOcO
	 6VB83saj1UPl6lDoCydzr7iZRsRnKFVU+3d+nTKkOX+RhF4QVg+zdlUPVyUrPfOz0sG+V
	 a1MQ1kXUa9LQl2tM9AcXOKCzy2ynk8Wag09ZZUrvk4MaLz7zauDid5ZNJf2HQZmcNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5HkBej2O/b9mADRY+kyFvRupobT26Tx2H/0+CrsNSRM=;
	b=VJxdkpi8G6N76NDPSg0hzb6Vrc3M2IMmLwzI3gSVvoV3fbXpvycXIrLwWm5DALoLEvVK
	 n+N8NNj0jhCO4IUq9O6P/JJVXYH5OIpBkSdb9D7WVE32NexdBwnXgEWGT1jDfKDlqO6ls
	 0HyY4iX9WRNd8Me1VjeU83EEBUkMnMHhoLjDLQkrNeciUDLVJkqtcCoMp3Sz6QODuOB4k
	 TwahPTBmJVRCt1MbEP+4A1ZmPGnyFyXzgpKn1jm/YhQSW8U0eEYiDzp1HVJQgjPD0omiU
	 VACqPMsuG+CFy390zGeRMu8oqA9K/v1jmz/e5utqdRvIrVaGTKjObylVmitdca63QGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvRY7gCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834ED606A680
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvRY7gCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221491F00936;
	Thu, 10 Dec 2026 04:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875790;
	bh=5HkBej2O/b9mADRY+kyFvRupobT26Tx2H/0+CrsNSRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kvRY7gCj514GIq5knsdihauRZslKFy1OHxk7CMQjdkaCDfd+keZZ9HesEibQv+Cji
	 pk4HzVttDA0XceDwV0u3PntayMaEer3AqlQ8HU3ArqK3VoBluAYc6iPSO7HhGrHPW7
	 v9bOHUYHAHXIoC8pX5LzTiTyYXa72e1rvvrLbB+jyLh6CLFS4T95fJiaulWuhJX5y3
	 /D4/ElhBCsXtDo8o8aqF3Rg6jEJL41ai/eDywf6Jti1KbdqZ6f4kgD7Q5rn1jaEPeq
	 Z8/phrJr1UUq5kemCSBobTTAXJ3jF+YP8ajJfr6ZrZ9E+l8r66PmvsAq/TTbCtwzQj
	 G7Hu/YV3Ir8+w==
Message-ID: <sashiko-outbox-260134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 04/23] net: phy: as21xxx: Do not write the IPC
 reply to a NULL buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-4-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-4-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: phy: as21xxx: dead check and wrong commit claim in
  aeon_ipc_send_msg()
--

commit 465a14a1921380f3996ec1b65df223e7fb3ae313
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

net: phy: as21xxx: Do not write the IPC reply to a NULL buffer

This commit updates aeon_ipc_send_msg() to check ret_data instead of data
before reading the IPC reply, moves the check below the
AEON_IPC_STS_STATUS_ERROR check, and updates the function comment.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 0a64a9d6e1fad..7b5f7712e1861 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c

[ ... ]

> @@ -526,14 +526,14 @@ static int aeon_ipc_send_msg(struct phy_device *phy=
dev,
>  		goto out;
>  	}
> =20
> -	if (!data)
> -		goto out;
> -
>  	if ((ret_sts & AEON_IPC_STS_STATUS) =3D=3D AEON_IPC_STS_STATUS_ERROR) {
>  		ret =3D -EINVAL;
>  		goto out;
>  	}
> =20
> +	if (!ret_data)
> +		goto out;

[Severity: Low]
Is the AEON_IPC_STS_STATUS_ERROR check reachable here?

aeon_ipc_send_cmd() already rejects every status other than
AEON_IPC_STS_STATUS_SUCCESS with -EINVAL before returning:

drivers/net/phy/as21xxx.c:aeon_ipc_send_cmd() {
	...
	*ret_sts =3D ret;
	if ((*ret_sts & AEON_IPC_STS_STATUS) !=3D AEON_IPC_STS_STATUS_SUCCESS)
		return -EINVAL;
	...
}

Because aeon_ipc_send_msg() exits on a non-zero return from
aeon_ipc_send_cmd(), this check is dead code.  The commit message claim
that moving the check now evaluates IPC errors for commands without a
payload is also inaccurate, since errors were already rejected earlier.

The dead AEON_IPC_STS_STATUS_ERROR check can be removed and the commit
message updated to match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D4
