Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719589;
	b=hbiQcZMEq/8Uhu7LBMmLOoK0mVNhIxuYWpRDcViC5z9z2Qwe7LQ7QPr7VqhKA+K5I4RQ
	 SxfBqlWTWT+PKJyIqtFZMuvhI0s+sonbJSr3DDfmfx2UEgmJ2UHOfQFqEX48nCajjE8vG
	 /K+bYy15K+WkWvStskBi95NouearFV2cpYJ7WpqDHd9kAn+uKTXF1LfuI2GJwSMdaQyI+
	 JlaMsyLjsZMyQHdBo/rRKWom6Ws/FDhvWNdaIz3SOC12oPc9BQBsLuZ6zUcnmP7Idte4R
	 5teCdPaKRX6sUDeBOTaTCefE+9l8U/8w7pQoV6sA3eFqSjw+WFNLtrjtH6TDoXupiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
	b=oF+E8tC2FSOB392Ro3tVlAI3Lv4aRiMsGSaR1kBMDCzTNkw6G0aXN7+UmBNeAwfKTvkE
	 cTRtjMLW5V444DwX61oMaee+SprMR0EU/GVdvealDdiWHEjIIDpSoRjPDOQgr4C3kvxSV
	 o8tFuspd4vahCwpf55ZBVTSfaRCslMJphFfIYw6DWlavn+wnddGTuCmXXznr3QYBbkJNN
	 dBFaJ7fuDZske3nQWs28PStd7P9vddNjh0Kwzk3UPTBvko6QuLGQjiZMlhlxYTf9Du+1Q
	 yrbIoYDPj21M4rdaGQUiHPEZkNSFB93kK+dJ7fyiSNlSim5t6BcmX0FdvCtfUCYMmrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IZhU/+lp";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C16C606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C16C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZhU/+lp
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so4068580c88.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 14:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719588; x=1798324388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
        b=IZhU/+lp63/p/MPva6wSp/VW+V89O04FAn6ygxWSK2l5EUyHYCyxWuFoTGD1tVzSJ1
         VLTvYmvPaLxMxpzeEVuLX8lLBN5d/dnpUwHJ/DQBAp035HPa+ttlRWv5Xrzxtqmd6qIt
         T+1wo+lKcbqv47LSqmYY57HjW6YbwMvSlQUuIXO/jtNA7cg1/t+9Ad2EttqAajAag4xF
         uMklTbwGriTm8RdXkfQ7Me/9n4WpxkuA+zxeV5fIo9LLkBrUhxCtkvY2K8xFRxyQLnXd
         I3J22pyMxBpwoeZuvifHjpNrYKXV3q7Yi3SSB8O8NOxBszWhd25kQvUNvUVI/dxcarGf
         XeXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719588; x=1798324388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwA+CNyg63cZoWpJoTKZyoMnu0v2hO5gHc7qMS+ID5M=;
        b=KlQQG9yh//iD6BiQnvylmCRdZaSlXOduyWevTvNf8UaUPIhuf8nlbRv5lGVChcJSMD
         YXbw+ZD8HOnMUYQCZm/CuVlyvtbmk69nuldiFy50DMzt2WM1ZgPVMv5xnnNuegXEjK0k
         3Mz13dEUnhyZrpI2ZqSOHtiQcfqOvOSyKpmnuRuyJ3oq+EwCXB6rcuwAveKwagh/p48d
         rfPfZ4/DcLdulnKcRcsm6cf0mx5b1gkRlRWlxE8rtPX7xlGWBXwVFVQvpyWo6/XPAuw5
         lx+OOLo+bcN0dzQSpY//PpjUI76XbjcUlHgipnpsosmndIxQ5ffp5t+sLHH79DIN0r8E
         1yJw==
X-Forwarded-Encrypted: i=1; AL+hErHJlkR3T5rSzRCAC22MAbkMdvhI9ataHZQQ+JgkAMoUor8Vekl5dAeX/r5F9JKq1Yv/5XwMR93U2rm+@vger.kernel.org
X-Gm-Message-State: AB4q+uGJOqk04mxpeJd771ejP8iXuIu3/+jv6Rmp0+GMncxaPypdu0mU
	nEsKlpq2ovUktT40+5IAOJSQNPY6GuQ/0cYzmTImFENCKTicpUMVshai
X-Gm-Gg: AZFdTZfMr1NivejMiCLdFJ5vuu0JZszZwHkY4QuFvna4IeZ8bInzt0c5YFPdRIKyQYg
	7CdfG+7ZEWvvwdyhnIyWKXG1AH0k4IvXZv9M1mx6rn8e81tt5gk0+LOxtq+FOL3b5lZFTMMAHLh
	UQ/BsWFasJ1/b0Lw4cDAzH1ZgUDs+dadBn56VgUYcFKnIVmg2Gn/5HixZbmec/l3UoPw2tO7sCJ
	lOna+Y7JVCNWz1v9a6SyMpvO4E7a+KUGskFqHpuRKnSzpuuydsBSqg9wUvDbCIe5DoxnjOSQraY
	bBq0hutkqRuJJHtdXEtbzuQ/HAuBdHesgDAQZhLPHN5ZxzIKFXNy019VmF7as8kbGbOJx8TiErT
	TnX4TS1Nz4GF0Htqy9bnMWGB8lNmLVwMHS5bHN2v5ZBaM27/09iILr1SkSMeaeVWMqLKMKjV9j2
	oXz4bgXwwhL2kSjTgo0EwHdw4G6CDf1fEYCiobdE0N3lmtTxoYid2oAxPDJB4V7GEXwwNt/PFsm
	IBRRWkbwCVaHsGjqpcgjT8fbV/H+AIv71/i3JTwtmExoBCfDI6sgqAoi6MY2PIa/rfXjHcV/rHC
	E4W6HBf+MF3bN3VThfm+0lxbKAMGp9XQk4ijWlzN+tj42xc86w==
X-Received: by 2002:a05:701b:464e:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1c1502ddc09mr2805317c88.29.1797719588471;
        Sat, 19 Dec 2026 14:33:08 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:33:08 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable Iris
Date: Sun, 20 Dec 2026 07:32:35 +0900
Message-ID: <20261219223238.1640076-4-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219223238.1640076-1-isenasakujp@gmail.com>
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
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

Enable the Iris video codec and specify the Sony firmware image for
the Xperia 1 V. The firmware uses the existing 7 MiB video carveout
at 0x9bb00000, so the SM8550 memory layout needs no changes.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index 37747a72b..180f962c2 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -591,6 +591,11 @@ cirrus,gpio-ctrl2 {
 	};
 };
 
+&iris {
+	firmware-name = "qcom/sm8550/Sony/pdx234/vpu30_4v.mbn";
+	status = "okay";
+};
+
 &pcie0 {
 	pinctrl-0 = <&pcie0_default_state>;
 	pinctrl-names = "default";
