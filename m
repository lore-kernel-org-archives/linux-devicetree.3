Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250402;
	b=ZQURBKv13lxfjS3uzWqhBjdrMU80ULpaQDTAfhBDOUwbdFUfQ4klXulTz389RS/WS/C8
	 unYuLx4D5Be0M1DqSroTj15OyYbXO+eJRv817fje32l0KsopM8bJRPLRvaxlWcTfSTRNM
	 B0rQ4sc8eGblN8ntUmNC0CshNtNQql2jZbkRQ8b0yNUnCCk7ASWdCVmCUsZsxJ/REpmTa
	 CKzwwn+dPfWcjHKxnrKxQRg1KSzfmlh63qLuoJdyvKBeVAHyTRtJegtEOMswFIRsQgk1Q
	 w6pEqqJffHV6742eNCxLNLzjqAviGqJkMfMBxUin+oKi+9kpGcrq0tIpGJv6RkyHSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
	b=Cgi2J79oHMNMFZlXnpS3oA9pI/fi+2z/coiMul+UMivabZhPHE+0Nh6mlx6Yv3M3g2em
	 XKGB9XeJjiGtnx9oU5h3bCNV7CSsMUqU98u997llI9dvrBmAYbki8mhb0oTxdr407/H43
	 +c22nOT4BRcbvQzHSAjut+b0ofJiK0cy79X9FRR4Vof8ed8KJnKhZdTyOGNqDFQNP24JP
	 D/rjSaUtZQ4/XQ/KaRAxmDzw2fyxoebVlHyJfvAdY1lMTP0q+t5Is5LdmPsRRTo6ZqKox
	 y+9Oux8aaiLimRHDPQIYI/LNjii3+0ssswdQpEUzLzWL5SDsPw/sjP8G5MUxnmspSVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIatYdfE;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72163606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72163606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIatYdfE
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce150734d53so1539094a12.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250402; x=1797855202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
        b=kIatYdfExv1WJSpF41VVPRi/MdSnxivoE06VyAfxoOuax7jwiqtCi/ICCiI5d9pCyT
         0iL9iwl2yfuEGnF4+XYno91O29EB7qqolup6++epsWSrKGDcoVMUSyBHBgFwV8hCTxha
         XaPucwZxPj/C8fH907mqyaPoSvW7Vf9YDiUfBpVwdwoAzNesUEUmbW7KEzoRQHLaKHv5
         fP0nkfF/McDgPwQNk7ro+h9/6czHQGJ4qslB8m+ndXvVGEPAKzdPqUbk5KQUjQQ7t9UN
         0G1e9FRAWEinfbFBkER3c6SMpgU06LbAc+cnb5b0T/pRgD3Wz7kbSQxOA2rV+dhXmf1v
         uq5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250402; x=1797855202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
        b=stdKp4Fz7P0yrlqJZwupkEQCVNQeZYPcHgL49fVcaD5C2yByxCiOeJcNesd9AzdBew
         QafWxWquSkUXRdjshEP0xH9ogkBH9EJma1Wy95+E8IDug1+S7JsIDxL2UaHe7IFCvkMi
         Tppjqke5XRDBo7Nzqvl5yDWNM5WAfaD0fQ4Jev9oKH111N93x4aDDknuYs5INaZqMUJm
         aWt0Am4eGsFM9DsScnhrob2bJOSqlYNJ9aQlLo4RcPnvKOaBMQrlJjg/0IwW1Tln4yEl
         BW6UOlUehbdM5u4NSNInrxd6CfoeVdNBld/xr2OhsXn8MofDYATUFkXBZjL0uiyuVaYY
         QrPw==
X-Forwarded-Encrypted: i=1; AL+hErEGn6G0G/CFYMbDFj3v4p1pmdKzmn1QXbwkR//iR640DOreDdkKDEe6z8PWlI6fYflPuASdObaUsrAN@vger.kernel.org
X-Gm-Message-State: AB4q+uEnVNngKsPCUkyhWha94nqOmGUEjgm6CaEk1k2MuYSsMQRLTiiB
	TrpzUuTSZky30YT9+BasAcpeCY4ubs6rpL84jAAHBshNs3zLoy3eaLAs1uP7u4YL
X-Gm-Gg: AZFdTZc2v3RoC7av/JZBHhoMmrVb8coiowshEvf/MBb2ewd7ruFoHM0NaysM3qxEs0e
	2a5MIKAiEcROhsz4dSW3bE2IlHOi1VRSVT/cp+lEk5rKgxtcG9Po58H+jdW2kp1fNe1YxZoAbMN
	zhWfeTFJo/QW4umotGj3qynGxE/gkNm8CnGX+iyM8JM/b4ziLfjANRiuqPw48EBQZJRZ082k55C
	69OWCNNbjer9suBI0iBp15+06xBme6nzhB0uuc15A6gkN1sNMEOOOev/14fx+ihH1FKZq4u3YE5
	zidVBZHImQ2+ojdFAWFkYRSi/CI02/2wf6NGgxJgOEUILXwYhblgx1eQMgakpaXe301NHBRJ4Jj
	uenc0FCX04C3waDHaiAp6ntQs4XMN4ssyNUYld6/MI0oC4w9CSQcw7vVxxR5CuTQrrvhUDR/Ufj
	4snOYNf/Rh1WoW+7Z0pv248z+jQEQIkMpHliSf9208zewD+zEp6tXynfgHi1QoBUFwdG/MgURXp
	DumJWOq4DWkuUPPbHKB0RkojAzLgfI0eeOuWOIfqGltejelK30ThesDPLD6QGSpeVrcOXgOOO+z
	9xHV0UPYGkAcZ3P7UztNEJ+fBLo35Lty6Bdt2hmKyz09ASbehmcGLjv9ojuE
X-Received: by 2002:a17:90b:5610:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b8ea018905mr4952996a91.40.1797250401635;
        Mon, 14 Dec 2026 04:13:21 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:3000:3b49:978c:47b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm16594589a91.13.2026.12.14.04.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:13:20 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com
Cc: andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neeraj.soni@oss.qualcomm.com,
	robh@kernel.org,
	sophon@radxa.com
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Mon, 14 Dec 2026 21:13:05 +0900
Message-ID: <20261214121305.3289635-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
References: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 14-12-2026 15:36, Kuldeep Singh wrote:
> Seems ice driver initially deferred due to qcom_scm isn't available and
> later probed successfully and sdhci-msm try to get ice handle but seems
> unable to get and device reset could be due to noc error in QTEE which
> might be causing this issue. NOC error details are usually captured in
> TZ logs.
>
> https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/soc/qcom/ice.c#n569

qcom_scm was probed at 5.08 seconds. I suspect the ICE probe deferral was
due to waiting for the GCC and power domains.
GCC and the RPMh power domains probed at 17.05 s and 16.75 s, just before
ICE succeeded at 17.38 s.
Also, sdhci_msm remained at -517 until the reset occurred.
I don't know how to get the TZ logs, sorry.

> Do we have complete kernel serial logs? Not sure why qcom_scm didn't
> probe on time as it should be quickest to do so.

I have put the full log, re-captured under the same conditions as before,
on GitHub Gist:
https://gist.github.com/ShigeakiAsai/bfc1dc03ddeda4c6c97117c5ce683d43
Most lines appear twice because of keep_bootcon.
The last kernel line is the cpufreq probe at 26.06 s, and the warm reset
follows right after it.

> Also, looking at device environment you shared initially,
> https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
>
> Seems only UFS storage is being enabled(in DT) and not MMC and hence,
> UFS-ICE will be applicable. But then i see sdhci-msm probe too whereas
> there's no DT added for MMC in the shared link.
> Can you please clarify more on setup you are working? Does it have both
> the storages? If so, which one is boot media?

sdhc_1 (eMMC) and sdhc_2 (microSD) are enabled in the upstream
qcs6490-radxa-dragon-q6a.dts.
In the DT I am running, ufshc@1d84000 is disabled.
The firmware boots from SPI NOR, and the OS resides on a microSD card
(sdhc_2). Neither an eMMC module nor a UFS module is installed.

> Please note, ICE works for the storage which is selected as boot media
> and not for the secondary storage with QTEE. If UFS is boot media, then
> MMC_CRYPTO should be off.

In this configuration, where neither eMMC nor UFS serves as the boot
medium, just enabling MMC_CRYPTO causes the reset.
If so, is disabling sdhc_ice in the Q6A DT the right fix?

Thanks,
Shigeaki
