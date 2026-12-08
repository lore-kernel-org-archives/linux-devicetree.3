Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739063;
	b=wLZsCUgmPYMAVL3X5aCGYd8K3mzuqnKLBBKnPgRwIFs31lxwS9LCAwJ7pOGa8pbxiXye
	 7KqAQKOFbbIwRLF6hNFNE6iEOkMs4xYE9QrUgAIdDcrv7knabnzQ2utaAHEOjQIXzn6Zy
	 yYXwjmrNyGZAjVcNZR5F1FZ3ozYhpR4PwZtTQaMpniCdzIfOlTqs3U3/ItSltNhyqpb8F
	 KOkjaEtdyFd2aYUKxFFO/6hCPkyCHh61jNCCoUunTTU0tPmBAFErdx+Xc+3L6knplcuxR
	 awjXlgEHPws/xpMDtqDGk2V/NgEcSeFELJoTPN/LMowqxLka2Dr81//UfXE4h6FKkEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
	b=ovL/v0V4rwM0xDEi7RagOlso3gOBY2V7gJRK6pjJnB8VFyurj90yWB+xMBqyRca/kDtl
	 yIBQBEpWbanEWvbXKPuJnOI7HhXSD8n85AlEIseYV2jJ4pIWp6qNhN+nepjEwA0yIOANh
	 Qa+2oRekTA5h14MFFa8onioFENibMaGscg3t52Sz63idUkpMcQOL9YqKOzScxL9LbK7xK
	 S6ukBi7GUI1nu0A2xNeXJWa18SV9pLCGGSgIk9zBAG3ikNtytG7wYXHqSbSUYrTRWuqHh
	 X8nMr/Y8Nhl28GTENrnEGQ4iEFNkAIK9FmyxHImrhVhFyUcVdDw6Dv3MAtFruJtrrFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mW2BWxCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B96606A686
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B96606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mW2BWxCK
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso1402319e87.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:10:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796739053; cv=none;
        d=google.com; s=arc-20260327;
        b=FlPFJ76ZmR+gk2IrZtbHoxnDdmYH2sl1f8lisec2Ps5W+l+aPWErl/qIk4I3UT0Mdx
         go4mdmRSupLYMgqrG938Gf4t/zv20vGseZ9DhR5VhAHz/lM8VVO7r8tZCLReXi7LUyIY
         vDGY7pLl92+T3uuYL5T1r2QUXVPOUeTIK6uiC+f5+bED5KlWX2fEWl+UMxAR3ZN8Gfz1
         zcUZNxe0LnW4eQyUY2SXbcdPkikuQAoYCOW9RJabFAwtfPkZFGHr5v8ttsNoTF9iAxcD
         OxXPtHDGcTOW42sO55qNHCPJInO1EmA+uSq4xqaBTxyd8LlhU5a4m4jih9uwBxBv7l6F
         fVtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        fh=Ba1o9BCAkyL2V86/eEnmsX+/4ilswecPXZSZCLynPKg=;
        b=ZAjPdhMUqwRT0JON3tFTqV0ieG82eUxvIOh3bze/oMZkVDskbrqWdHuGTcpWHsFcJw
         XEgPhpQuYrbzb5BZq87mAwG2daOvVxGcRMOCILyX0q/J2Cp+7SZLv2xn7JIEXpdIgd6w
         DXZ22GFQedImbqlyf14b7JHw/alz+d2Acp/yxYwqdOAQqxjTRxh3TtZiaB+EOZLmiiPh
         GBeVf+sb6qKOqSIYAJmjQ1AC2NmUazCRzscm2ot4p5E3sO5JG4xszydoTEH7UV7NHIrY
         yNXwC+sks8EnYdDY/adUHR2UU7fy5NvFM5VSir8uHf6aBl2Z2dqKpydatihlXPgKuidr
         6sZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739053; x=1797343853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        b=mW2BWxCKpHBsBnOvLA3et4ZTVPM8YWGk70bWNosYe0MaH6e1YxbWpAChV2CMPnsCZP
         SyAIEUOQ7IpdbQ50xBw2CZ9H+jiqc4PB0H7jCAoYHfE5MeYMSy4pYgm7WvGbCdRGU1fs
         EuH4Z9Jk93lEpf8y9lgOApy8wuWtcQMta0vaonVozKzyTg/JgJjLFa96AvrxVFW7FTCT
         cF0iGGQErZ0GkJWTLEmXeh2NKzn9CeVdWUD/ZMdsN+IGtIT5wKTkh9z7e/MVc5S7HwVy
         HgRmGEAJqihLYmI5vU7tAA3uDSNvJ+03IrHEUtoIcvn8m7D5j2Dq5bFNGsFH30u3gKUX
         VShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739053; x=1797343853;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oF51os5FX5WJtZWr4+t7/gnuf1EcI1DMLIC5kkKcKSc=;
        b=zx8b39BNBN2TTFxF3yXtEUSuhi2UU4Cd9tGN9hqsvS9229d1P8RFj7hp0tJRgPpV8j
         5s9uZt1xnlMWNFrC41f0pLybN10llnuEJlUvLU2uviI34kUhe5TroAlTfSysdcf+OtuV
         Gm4nJG9Tm1Gtigji4srdpQhAOJBzsclv+3Fpu1V1bvLI6E5uR5iTS9A328nH0Y/oPX+K
         h6UU1momfc04uiP60xsGXqgcaOxhfFziTGgyj+LuYno4pvwfxynvhYbRuaFeTsrmyIlB
         dbrJP98FB82yQ+ReBtK9rQg1W2sMVmegEjxbj1Bve9aN7rgdzMMW9O+kDGTHypRYCok4
         2gbQ==
X-Forwarded-Encrypted: i=1; AL+hErHJCavHn794rXuIicSV3v3rTLYuT5jXROPEQm93Er9LWfG3t73/npdvQkzxF0Bi5J8CzFy6ILwc5KAa@vger.kernel.org
X-Gm-Message-State: AB4q+uEvDZolzf0uPsrRJxT6/XDTuh/3lgZWTBWf8/agnt7b0z9pgcgv
	87cDyr5oQTnmLDJlUaSdB//B5xLcuBXMgdvtGZb+nGh3gWaVxlyPmKVqndOk9RoggXGsJtzJ8k+
	Wf+etzuj1N4OlBqLdW1ke35BsCWCeLW8=
X-Gm-Gg: AZFdTZcGgS37j/RRKbgll5Z7yl/5+EQ/JGW3Jwh14F2ddX9dfsb8AyGRCycEljGgpJn
	G80hRWPwSXSO1orAcbwOGZKKsWuJYluVNdlwv7fQOdlzxCq09Gub2tjM4dnZM5aEq06KY1Rn3gZ
	Ko1DK84aHactlKHV9GIrpAQTkYln4ZgQwTcGYbnx+bVS54vhPaLDAWb1c4isUoqLBAAzziQkVdx
	xgFE4mCnTZY60fMhRE3bsTfGXJHS+87oFYwhBJ4d5/o1hiMwPvLon61N2RtSihP1RMKwYaO2EGM
	iV0R2Q6blf1KkPRV7XKwfhSj/h3RAxdg6gKhdwVIpUhLyU0nf0Z+xqaZIvQDRNLZgiPX/iXi5NZ
	4V57LWr+k1ze6KckeBNWGzHqtvpzYAV0B8q/1pvuZezY3IzTaRWV47jXLLsCZ/R5tHs7q+ZxHrT
	iiFg26wxHQqwLmw68p
X-Received: by 2002:a05:6512:3e0f:b0:5c3:97ea:4dc9 with SMTP id
 2adb3069b0e04-5c397ea4e57mr2040174e87.2.1796739053275; Tue, 08 Dec 2026
 06:10:53 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-2-ecab520a9597@gmail.com> <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
In-Reply-To: <a22cb762-3898-46a4-ad70-d7545a74ea6f@packett.cool>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Tue, 8 Dec 2026 15:10:41 +0100
X-Gm-Features: Aa3M54pGqBgB6Ep-2CeM2aj-Bqq7IiBdFLQWCbcQ5wh6sL15wBxA_zaIfd47zC4
Message-ID: <CAPcTEm-mYjc1C+R00x5_a7KOSADxVKo1o=ARbaO8vQSmZRRinQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Val Packett <val@packett.cool>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 6:18 AM, Val Packett wrote:
> In general, this is correct, but what's the rush?

Hi Val,

Fair question, and sorry for sending v2 without answering you first.
There's no rush on my side. I didn't know you were planning a single
sc8180x camera series, and I don't want to cut across it the way I
did with SLPI.

I'll hold these two patches and resend them once the SM8150 camcc
patches have landed, unless you'd rather carry them in your series as
they are (v2 has the bias-disable change and Reviewed-by tags from
Vladimir and Loic). Whatever suits you best.

All three cameras work on my Surface Pro X SQ2 LTE with a downstream
tree, so I'd be glad to test your camera series on it when it's ready.

Thanks,
Robert
