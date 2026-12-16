Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420851;
	b=i9StZDB5SPZmt+48dy1vDYX8mxk9HBCkmHgPSzKxgFvTlFNxEL9kAYQgj0XTRncwpaar
	 dFjPFTpNN0DEFWJ1ra0cgwJTyLzAlhOR5sa2fgWbwl6yuBPEA7yPLIzBB857L1CAF9le4
	 cAuXkkc24SQo6Q0cxRICcgb8j5i9G2xYoNsS3O/it75W0TjIRFnPszYCV9s8Qej5R/MpY
	 uT/rFdr9udjzesOA/jL+9W8sce3JW7diC6wlxcB+rUwrDc8GxSjjq7aRd66ImEAiiruFl
	 VNvIZR9tmPGSxdrGYDJcUoF5g0Z8+RPs/iPx2sT8KQE6y5aL/FmYoQr07ouM7sthwFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UNePiPSD5cBiih8HA2qGvCUqm+Ps06OSK/+mzYV5A/8=;
	b=VjFhhacfWPg1kSSPMQI5NpzndZ+Dn7/P01fQap6LwfV55rU6eA2xI45HRmS5TTn/plBT
	 Zlw2Z6gTud2gcxzWlUcSPThnfmA43yXV5GV6PfryBb6CXV8sJhdv0AGGMN56b3ZcX9Nps
	 WGyG/I4lTC6DQ5BeK8Ihh62ZUkcD84B8jWLkz6o72HMvaFb9gNrtFdmJormAx7Tf3ivFN
	 Iotd0EK9kzhkBGTpV0+m5am7gCEoXJ6d2/CXrugIA/lLO/Grx7G38xcRAArKt4aJbHZOD
	 cv9lfK31nZ8iCPHPI75wdF76y2p8n3j4pxL0J1rNpkny6uRCBJvHRUnOyTdpB49R2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhAGhq8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B11606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhAGhq8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019DF1F00936;
	Wed, 16 Dec 2026 11:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420851;
	bh=UNePiPSD5cBiih8HA2qGvCUqm+Ps06OSK/+mzYV5A/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BhAGhq8eaPUBgTwZozqS+Nk0QtxCK0TCN6/ZwW4+tikIUtFnidUC3lG3z92HICL6m
	 Qv5H18LD2rn0ky5T2vtNJkGYh3Luoza/PLYkuU8vAhs3SHCNCWIXk4RGCt3FMGDx/c
	 ENXY8SjjbjZ1Kqz6KvwwYFqzcVdjtuMF5sIpw61UhxaJJNZhb/hjCTyRM9VYGrtYbz
	 dGuwCNtmhoei95ymJzOo2bofaiuCBPs0oRbEU+0VI2rqhAncWsNn4YoPR7LAOcWuLN
	 uhBSqmDZUjjqzj7LHeNd4UgG+gu36K3DPEPaJ94kovcaaPCGifbSQhGWIElq2/4T+b
	 8GG5XIGkgZQgQ==
Message-ID: <sashiko-outbox-272903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] arm64: dts: qcom: ideacentre-mini: Fix the
 usb_mp port 1 repeater address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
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
Date: Wed, 16 Dec 2026 11:34:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for eusb6_repeater
  address fix
--

commit 3893a83bc1a248d866eb20eb1e9939b2c587c7d8
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

> arm64: dts: qcom: ideacentre-mini: Fix the usb_mp port 1 repeater address
>
> The PTN3222 eUSB2 repeater for usb_mp port 1 is at 0x4b on i2c5, not at
> 0x4f as the DT says. i2cdetect on the Purwa IdeaCentre Mini shows a
> PTN3222 at 0x4b and nothing at 0x4f (Linux i2c bus 1):
>
>      0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
> 40: -- -- -- -- -- -- -- UU -- -- -- 4b -- -- -- --
>
> i2cdump of 0x47 (the other PTN3222, bound) and 0x4b is identical except
> for four registers, so 0x4b is a PTN3222 too.
>
> Fix the address and the node name. Label, reset GPIO, pinctrl and the
> phys reference from usb_mp_hsphy1 stay as they were.
>
> Tested on the Purwa IdeaCentre Mini 01Q8X10, Purwa (X1-26-100): the
> repeater binds (UU at 0x4b), and a USB stick on usb_mp port 1 enumerates
> and survives suspend/resume.
>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

[Severity: Low]
This fixes the eusb6_repeater address originally introduced when the
IdeaCentre Mini devicetree was added.  Should this include:

  Fixes: af241225893a ("arm64: dts: qcom: Add the Lenovo IdeaCentre Mini X")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-x1-ideacen=
tre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz?part=3D7
