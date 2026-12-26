Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317491;
	b=kgJp41A5F1DYeuSi2IjxvNN30VtNnG/5APjFnPAiENfks29GZzMLj5GGf8Dc94KtsrHU
	 PsmN6guZIhg3kQQ5RlZuJUz1gAtRcL0VXmvneJZHn4y4uVvO5+/XHvDmGNAq91SFisIGU
	 ziVTEJlvDjQE++F9rHDwRrP8MkaAYk7CfjT/QEfCJ85lGTuEV13HJbnnSLAsaNzTytnbO
	 myFZ5U8zZzmBF5tHnDSHdi1t/Ax3j9cPEBmiCFjNcwfrNYznnOL+f5/xntTEMCpARctAt
	 Q/gbDmsi5/4T2c+8K3QQh/WbvPT7KWtcmWl90jpeRQ8SI0D23dVhS2EyU46Ub4+dh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BRq/KkIROzj5CAl9e/5CPSBglqYy2sw3vuP4Dea7Vic=;
	b=4x6XuX1wJI3j8tloc5i5cMZuYbe0M8VP1U8I+UeC3ZwUh1hiPirSF8bH/DzhI4oLzpRY
	 nKYQLii5WW8Tip0Sr3CfkY4xpPZNWyJCCqrC/SrvYTWPfPdarYzZgLCif7/AP7qk1dB5P
	 xOGXWQkKOkRgnqagoNqwGdi20dqwtmZ282+/uPjeT9v03ah6AryKUJC1FKL4JplIDVwVV
	 O1RooHnfF9mrN0tL0Am9QCYqoafout/W1DbgXq+RFABTaduH96jf+CO2+0j+1o0wwTOp4
	 G5OmhqPOU1V69vhxUJFzAEP/9UAQ5iCPJj7o4znqb44P6izCE9y92f+8wUwodxSB5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VQnVa0W/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C02606A31A;
	Sat, 26 Dec 2026 20:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQnVa0W/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB761F000D9;
	Sat, 26 Dec 2026 20:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317490;
	bh=BRq/KkIROzj5CAl9e/5CPSBglqYy2sw3vuP4Dea7Vic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VQnVa0W/zQYDdfnPnETu+A9IvuH2ur1+L0dNX52CXOnsProISwBPa+pqej//Re3W/
	 BkudNj6RdIsE+0eVLKXGOHiR1/DfCuJ/kpuzhq9VywNsG8QCFstjw9KmedFZXd73Wi
	 +fJw7skbw2Zr6/LP0NNGNh0TBYq17CoPwJTFRZdEe+Vh1uANrdFfTmtXD0IdC6sFto
	 fs6ProKvBtN38541L8KxNE8CGif+3x2RsSsbLvGxHa33HXLBmXVWUMs5bRg551bGVo
	 kRFRbCFfBwS3RRGmz6HziBKUVagKlp9CqErTkq1WvbAtBM70U4WD99Hbx56PrXHBR1
	 lvZ7vmzQ3aI+Q==
Message-ID: <sashiko-outbox-289234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] arm64: dts: qcom: msm8996-oneplus3t: Add
 qcom,msm-id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-op3t-boot-usb-v1-1-e1592444dcf2@gmail.com>
References: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
 <20261226-op3t-boot-usb-v1-1-e1592444dcf2@gmail.com>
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
Date: Sat, 26 Dec 2026 20:38:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for commit 5a134c940cd3
--

commit 396452f24f9afe8f39042738275c322e96292ebf
Author: Vladlen Grachev <webholt@gmail.com>

> arm64: dts: qcom: msm8996-oneplus3t: Add qcom,msm-id
>
> The stock bootloader (LK) of the OnePlus 3T picks the appended device tree
> by qcom,msm-id and qcom,board-id. Without qcom,msm-id it refuses to boot
> with "dtb not found".
>
> The 3T has the MSM8996 Pro (MSM8996SG, id 305) v1.0; the vendor device
> tree uses the same value.
>
> Signed-off-by: Vladlen Grachev <webholt@gmail.com>

[Severity: Low]
This fixes a boot failure from when msm8996-oneplus3t.dts was added without
qcom,msm-id.  Should this include:

Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3(t=
)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-op3t-boot-=
usb-v1-0-e1592444dcf2@gmail.com?part=3D1
