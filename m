Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840193;
	b=yTM7B3CiS8iz4l5DqDYjpEpXyx95DzZE1PPEU7Dwa5Kz4glP2DZXEzn3GnjeQLLRIH1h
	 +G6xZyOGqNstjRXQ9yeeW0YM4r3a3XZyLBlKrdVc2iU2Q9JLwnvQvumkx/M3sfzAwWHxI
	 5RpBoPnVKyitVKQG63iqhzr1Plp31Q1cl0LV0KKUR37IS3YDZnnCVIdwZy9e70Zyuwfv5
	 wzBT7+vB67t+cWYrTNupPBfkeW6NPFP/SVqsu3n6RhYAF0Fn8hPOHYMpENDlEwWXUBHCT
	 Hecv7ANirPhHXPP4vTnbYKI8aLVjT4VXH0OnMJJ05X7mRFnk3qcGCYE2WzdTw50kQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cBBN2ivdIVtkNxw7ho96f14duYsyH781KVvQD1JkGxU=;
	b=ZR/IYlTXdP0Vj4CrK4qAJEr2bM50nHvuJpUo5HQItyzk0g46sfAqTBlPMlkDI7jCa8U9
	 5/SYhMyFAOveeBrhl0OFV1GFTCl/noSnnMVLoytn5MdPT6veSF3YHUFr2RY/9WBNrSmou
	 Yd/ByugLM2S7enfxQUBzzSC6L5W5+jAmpDe9XtmunnFVxYLE4/vIE2EMsdmNooI8dHQol
	 rEgMkv0Wt+BRlZTwpoWu+jxBlAlbYHZr5Txs+pRFwJ/bhBgclMx1Y3bsWnSUA8G9bOeFx
	 kLc7ShVUtNKrCacVm87+rSxa2TbnsaKin83kjz2YM+rfR+4yLRGhVyhhkEHpy8svq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh341NJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A778606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh341NJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C64B71F000D9;
	Mon, 21 Dec 2026 08:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840193;
	bh=cBBN2ivdIVtkNxw7ho96f14duYsyH781KVvQD1JkGxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hh341NJ46c2roIK4th46Y+Jdl2pJHAd03BSqGv2+tgmpRgBn0LpniKEg/Gz3yhrXx
	 JuYDj/BECpB12JD6Cw32kwbe5NEgTU4DH0zMHzaEPEgOqSt5F9lLsc8ZUnBWr61hDZ
	 qUbS7nl8ncc82uLLbJCY/dyF8a468TSJDtV7Z5p5uVn9CpvURc5D+aJyyfuyE88fMg
	 ZemGxV71dDmuTUZFfasWtdPqzqo8EPl6iG0liF8/NGYu8fmLyQaxmSGUPfmQZvR8nd
	 9ABwergJlMWBzLlLDOKRCLry0XZJC7H4Smjve2a8uueQlb+Hv4vjMdbs0MMCKePCtn
	 wO3bFPIjYNnTw==
Message-ID: <sashiko-outbox-281174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] power: supply: max17042_battery: Report cycle_count
 in full cycles
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
 <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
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
Date: Mon, 21 Dec 2026 08:03:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: supply: max17042_battery: missing Fixes trailer for
  cycle_count fix
--

commit 0e5ce95f351d56791b9c3eb92be496aa17798830
Author: Erik Peterson <emcp@enser.io>

> power: supply: max17042_battery: Report cycle_count in full cycles
>
> The Cycles register (0x17) counts in percent of a full cycle: one full
> charge plus one full discharge adds 100 (1 % per LSB in the MAX17042
> and MAX17047 datasheets). The driver reports the raw register, but the
> cycle_count ABI is in whole cycles, so userspace reads a count 100
> times too high.
>
> On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047),
> the register rose from 30 to 89 between 2026-11-02 and 2026-11-05, one
> LSB for every 2 % the state of charge moved. Over the same time, the
> gauge's own current, integrated, came to about 0.65 cycles of the
> 9385 mAh design capacity.
>
> Report the register divided by 100. A pack with less than one full
> cycle reads 0.
>
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>
> Signed-off-by: Erik Peterson <emcp@enser.io>

[Severity: Low]
This fixes the unscaled cycle_count reporting introduced when the
property was originally added.  Should this include:

  Fixes: 086ef502c202 ("power_supply: MAX17042: Support additional properti=
es")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-max1704=
2-v1-0-90ae61a26cc5@enser.io?part=3D2
