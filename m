Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176885;
	b=Sellhjd63lCEHoBr/Sa5sviQfodcPWYm5BYoC78RCq1St3ultIyufVs3eG6MwvYjCi7h
	 s+zgywkIAS96MfFriQbyxmClxxVVO+zh8srvaTpld4fBRusfjJEnY3R0k42EV1d/kTExy
	 uIR62uIBcjK8IQQYB74WS3AmofztegFwuzdqthsnHCZR9HdE99EdjDY1e1SNhv34wIlGR
	 ZytPlTLaqNIe/qmFwu8q6blhCcHse6LGv4e/v/hBKSLIi9VsKfSlXx99RELGZrL8o/+y2
	 F0++pYP9MuVfsc4k8JfJmFkLqXv4E59Gr8rrzIMXvE8iwelDaoYdqIyXwFnhegL+qKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
	b=Z9CpvBj3+gGkoDcGOyVdV4flG/WyqUF9ysFymRcWGY71j0g0x9ar0AUrZx2lrfQjqjRe
	 RB/DyWEGC64lM68i58M/l3C9sKlZ/iESLhMP+286CUo86zxCSheIFB01p+0Ob1XvvdSXm
	 HtMcsOO5TYL0BFrtJEiLrpWT41z4Dq3aiViZUEgkIZ7Sd9/U9Ilp05vgtPS2OCX/H577K
	 ++jL6ZDzW2nO0TeHHSK7SvHmYEchfw8aYdXGA2orLqjCX5LjMMbyVRJbxw853YmULfn1g
	 7Uzs/1GjrhZKwR4LDfmoWET0pbbQmlVZQ7A+pX4mUf/HYz8O0MpRYXny+1VB3ywZwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbEJejtp;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C27C606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 15:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C27C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbEJejtp
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1874478b3a.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176885; x=1797781685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
        b=dbEJejtpONmBe2q69KMFveGBrdrKDsLd1klAkAsdS74o0LpemdfQzRU29Ev1IislId
         9U0daESgEMMc5NHLx7csQtHS+AQXy7jlJf1PX+NTmO4TdIH/vggqQvdrH5ybTQ9xq08v
         E64mCyiifRrjw3a2OxWoletz0EsrW4y0mSTG0+XNAKxgCCkrrVPWSi6Z4G/xCCzUda56
         +oGK0j7rbVCt8fkV1qroZug4sWYZ+gct4qd56IZ69bBkfvbj3LxTllx1A0nsCGihNjBC
         yZKtDcs2ImiUYbLlXOwerCtzpLYskjRupVUOnfoEafsoWpddnQSDzAUmw+6c9YKoqTjM
         F9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176885; x=1797781685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJxgNdeI1rYW6ZZHoZVHO5ZUm8yvP8wM4boyuRKxUvs=;
        b=hpXI6RrSJohqh1WHqdjrNf28HLauR520a4SrBCxtXYOcDX5GJqOUBWQ9QLD//PrLLI
         2Ka79Dcx7RFWJq4e8DbAgrGHZe4Q4lZJwlEAGmFIcDmFNtMv4GGC4yJcLanG8VRRdHmn
         +eGz6wORXaVsibysJK9mADims6H/GFS2wWLLaViJY5dhsu+NlbPPEaafc9HUCVKZg2Lv
         O5IaQ82r82iMYVxemzssLnojQHY7yx8VtjADJMJ3tCNTOPcaQ96ePr5Mub7LLWqQKMB8
         MnKiMKMnvW6wV3mg5LGvnnt0IQJr07gSNgMW/60amFnts5ffM3M3RYTKR5pt8vfJtY0o
         06HQ==
X-Forwarded-Encrypted: i=1; AL+hErGATH5ze9BThUfXoi6kUlbAJrL1ElHEiXntK4ZO5xpWYaP+SA0xTbPeMymanzFgnAF3r5/W8rYTGwCf@vger.kernel.org
X-Gm-Message-State: AB4q+uF8zWK1dnWs8sVOmlxGvkB7F7lizYRvLYvkcy4ZNF/iopLFumeP
	JiCfKvBvP50uZ0awRdiAPwbn7qMEuxRxuTRRjp+5/hp4AahYn6fLQzJN
X-Gm-Gg: AZFdTZcK7gF5mo8fJXccB5iBKElqVn2uMl5D9uriAc5fTqu+GvjUpMSyfMhwUBIFAlg
	ReGxWjTWrRdJDIaFg3b7aWkLbsY9XpiQDW2+ho1fp9D+5hLMgfaS5qfS5YrziZI+gticjmVIeSs
	TgL91jmpjZ0SQv32LnJ67cScpMIOpI8N4TZguTx06MIas8rBVN8P2q636NaQxrDRk2xI9I5vHxg
	55BVGalqxlvKJY/g14gjGcJapWmgrt3YGiFLVc8Q0YJSKVxODdnvsDvDXvqDiYsSh9bjzY1Kpst
	mwpJGT9vzTAqCBfQ6qCBhmOeEg0zkWzs2T5fugA1mk2KcyS5Wqemp/IoWWTV+IWYtClqRneu5bL
	WL3GrdfoAjF52bfuJ9mm9UBJmamXSnj8s12Nq2ZSQqx8hxgxIclxjnbfG4nwJ9PsxU47stQYsgy
	Nb3UOIlAYUyIoHGpCHmX98SepVbOulnnSeoDRuyeg1IQLSjeZgWpYLDX/l1n4sHak1x+C1vbslS
	r0Ui2k35Rgmex9UURubfKKiZLaASHOckDCz3CIgqzLexyHVK5XXlSBeSE/xZRyq5Vk09woc4cfv
	+2Zqsrk9pu23KmzM7ewsA6905ma8TmK3SdFM+7rY1AUiLOT0R4s1t7U8OzxGzannEH71yI1RSh9
	XKnKxSkD9COls6lohBVKOAJPcRZFYxwuaxpUbBAfptEOzuxeL31JHb7g758dt6SeopAFez8D6xU
	RP3j0IGxf+xf+4Esf8GUAhx/OU/CVZpXdw1sQBQR1ATKE1XqrXa9A2rd1peKNSFddEodDc
X-Received: by 2002:a17:90b:3e85:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b8ea024a3fmr2925969a91.67.1797176884734;
        Sun, 13 Dec 2026 07:48:04 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:885a:5268:156d:4d83])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm12273558a91.3.2026.12.13.07.48.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:48:04 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	linux-tegra@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to the DFLL node
Date: Sun, 13 Dec 2026 07:48:02 -0800
Message-ID: <20261213154802.5990-1-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
property, so any Tegra114 board DT that enables the DFLL without
providing its own nvidia,sample-rate fails to probe it and gets no
DFLL-backed CPU DVFS.

Add nvidia,sample-rate = <12500> to tegra114.dtsi, matching
tegra124.dtsi. Existing boards that already specify a board-specific
value (such as tegra114-asus-tf701t.dts) continue to override it.

Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
scale up to 1.9125 GHz.

Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts/nvidia/tegra114.dtsi
index a5958f3a965b2..74c35fa3a4187 100644
--- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
+++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
@@ -987,6 +987,7 @@ dfll: clock@70110000 {
 		reset-names = "dvco";
 		#clock-cells = <0>;
 		clock-output-names = "dfllCPU_out";
+		nvidia,sample-rate = <12500>;
 		nvidia,droop-ctrl = <0x00000f00>;
 		nvidia,force-mode = <1>;
 		nvidia,cf = <10>;
-- 
2.50.1 (Apple Git-155)

