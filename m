Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528725;
	b=FW8MBSEttn4V1/j3tZwdvDUc84lS90wntj2eV7acKt00UuUtDGnzzlPIdoCNgviw8dQx
	 z5Pi2t7pQVrmNVsUP5OanmXVH6DhpLEk+WUYnVW7Zezv+EXxzM6v3dSeK1ehzAtO/hTti
	 Bn6CWKPCsva6syznx/JsvvL8tslWO33xs+DIFaihsWCFH9fBm2HvhzMIO7SVANZ0YCspW
	 XmlN9NoOGqQFOn/QXFG8NOmBuRKUXup91qKbNqcGYACp6B4KXdBYknQfoU2JhRlTni90a
	 RfrmS/nI7sAEy1saFqjFeGzmPlUSUKwe5RhgY2e/JuEaIJ8ZC+ZNTgVqcrDw1IdHtyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XlL6ll3enrsffG8arX09KKd2G77cwMKJejklLkCv5/k=;
	b=Tjj2J+bkQFNFnpCWK6awvGB1ZXCHO8gbZgsASI8Ha6sIg/T7md556aS8ca2Q3fizgBEz
	 wOmFrvddr4wyPG/kUDPjLz2yZs9aCobs/V3r2kCtAM5hWMPkJVe0+5DhgGr9o9frG3I+g
	 nWXmf4RtmHDHF+bFo3sdlyTePZsMkMlpLB9m5csQjnMMmfbl9JWx/3JnTSGpyK7FM02k+
	 YWT3B7Wbbp/nJ6uRDHo26SIQfJ4wvnzqcPec+opuNZU7QaHtp6IPxn7D+4E/eMahT6bNf
	 vjkf8mqJ22CuJmzyCVtNv7Wu/ZiawZ+dbPu84FhlSEfYT6l1D7MgUZLTnGz6M7W8APw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5yVxpq9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738B4606A31F;
	Tue, 29 Dec 2026 07:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5yVxpq9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4671F000DB;
	Tue, 29 Dec 2026 07:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528725;
	bh=XlL6ll3enrsffG8arX09KKd2G77cwMKJejklLkCv5/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O5yVxpq9J9iZvJmEatHipv9PXjJzLm1aZa/Hq6XFvFRNbQbeNk2nubeWVkwgmT+ks
	 G7LeS/5zL0wui4lRzzmJVWKIeT0L0xlr9kW3sw3iCDtSH8gQJc5Exghc/qiFqbR4+l
	 TpJXJFVLB2dJAFjoahHZTuOhRRC/1wKLWlQZqRDaKUaB6eL8IfmjK04NopBQIOT2lT
	 3yZQD3cdXr7U/6t4P9CWwYMdPBEPGk+buuIrPk+PvAL5xX9ka9TdqtRIiFtiEkWAHW
	 r5zJO8dNCD6qSfbKf/aWm8qyyOzAvskqll4AHLlDZUELuy2ODSSDfrKknSFmOb3+oc
	 T73aSj5Bju6tQ==
Message-ID: <sashiko-outbox-291243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 3/6] arm64: dts: qcom: glymur: Add TrustZone
 diagnostic log
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-3-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
 <20261229-qcom_secure_log_rfc-v2-3-e04302779d2d@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 07:18:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: glymur: undisclosed simple-mfd change on
  sram@14680000
--

commit 6479c76a1ed1ebd83c65fc690717e78abef5895c
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

> arm64: dts: qcom: glymur: Add TrustZone diagnostic log
>
> Describe the IMEM location containing the TrustZone diagnostic buffer
> address on Glymur.
>
> The firmware-owned diagnostic buffer is 16 KiB and its address is
> published at IMEM offset 0x720.
>
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

[Severity: Low]
Should the commit message also mention and justify adding "simple-mfd" to
the existing sram@14680000 compatible list?

Matching "simple-mfd" in of_platform_default_populate() populates platform
devices for all compatible children of sram@14680000, including both
tz-log@720 and the existing pil-sram@94c node.  Because sram.yaml does not
document "simple-mfd", this parent node change warrants an explanation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-qcom_secur=
e_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com?part=3D3
