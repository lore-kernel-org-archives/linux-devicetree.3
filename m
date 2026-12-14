Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242942;
	b=5QeTYK5qwoxcwgU4e6cU4my4B0heI7nQ91uBPYali49cdXXYzbubzgpO+J66/ML70wc6
	 CNf/P0KXa+PkYmgp5bDOpqWsMwYEeFWCUexgUfBwhcqHdfWOptYq1dXpOYiNFRphDC2sC
	 fP1uEJe4TnPeaJ6ofCYS/YrezoMt9k6T1i1+sWiqfTYw/2cI7xoEopYakNb3ai5V1EK44
	 imiRkojWuQ3w5y5nUEH5BGExnTfU9xvWA+8dLHBWkrAUF5NF5l5RgiShiOvdMLAFSzkH6
	 7eP0pjuzklRNlVqeyOzq7gMQljSYdeSG+ZeXxq90JSid2ct/6ak52NZM7YUjV9ju/Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zG66yXnJuQNwoNKMIFH0X1xx2HPxbPuXlvkvTNDydaM=;
	b=SDYU7ltPOco6deLWi8XIpRRK1ckPs55vFPCC68yzMGxMQQGXEbJXDguz2MwpsC/KsMSy
	 a+7xziDn4+BsPYX9fNfPp/MHYfpSJhsSuTuGak/Wn4Be6Y63H6NaQeMRp+YvADvl6QBpQ
	 PQ8MQPotlbPiLcuYYLPVAG5ZNyBSmpeDcWhzZrTrW5VnUYBEuYL56JPITAFKELIIgjQAz
	 O9pIfy7RM8pf1n7mJgGN8sBRXJGXnpdVgyqiSfQdVVIX0e2GmHbxZsg7dtYG44qY5qdJn
	 9CC37TcTPZVnR8blG1W0dC2SiA1za462FrBnJ0b7FVcO/XJCPczgiM+ACAfhrvSbYDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WJS0ymD/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A25606A336
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJS0ymD/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8321F01567;
	Mon, 14 Dec 2026 10:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242942;
	bh=zG66yXnJuQNwoNKMIFH0X1xx2HPxbPuXlvkvTNDydaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WJS0ymD/Vh+POXZsfPr1ZtWDiWvGMIcFjJ7VcrXaWvZbBmOjaztB0h36MkLnPnohF
	 H4af/GKe5D9MxMwJG4Ka+iOU3z/lVTCnJE2TZ3oNkIBKsD3Tu+EMujA0UEuzAzMos2
	 UlewYsye5ID9lKKlicEocQ2uN5Cq9YTcqvWUvyUnzmFrpLtCiBOM56FnSpEKAglCS9
	 2rxYwaaUeyWrW+JvcrSy1r6QlXPmDcCZ0optgFkWKsJj92rwDGjC0BMNY16TN3uKHG
	 wPYihMuKlfM14F/etyCR2QEFIgZPwpdZ+ZPYVLt0+JtX9GaQ8M1m1oDKc5mFF56aeR
	 AEVh7ZBGuUoqw==
Message-ID: <sashiko-outbox-268266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] clocksource/drivers/timer-riscv: Mark the clock
 event device as per-CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-sg2042-stimer-v1-3-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
 <20261214-b4-sg2042-stimer-v1-3-1b6fd4be939c@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 10:09:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clocksource/timer-riscv: missing Fixes trailer for commit
  62b019436814
--

commit 924ba8de69ff45fef0a11ce1715cfa1ed3867033
Author: Han Gao <gaohan@iscas.ac.cn>

> clocksource/drivers/timer-riscv: Mark the clock event device as per-CPU
>
> The clock event device only programs the timer of its own CPU. Set
> CLOCK_EVT_FEAT_PERCPU so that it does not become the broadcast device
> when another device replaces it.
>
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

[Severity: Low]
This looks like a bug fix for riscv_clock_event omitting
CLOCK_EVT_FEAT_PERCPU when the driver was introduced.  Should this
include:

  Fixes: 62b019436814 ("clocksource: new RISC-V SBI timer driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-sg2042-=
stimer-v1-0-1b6fd4be939c@iscas.ac.cn?part=3D3
