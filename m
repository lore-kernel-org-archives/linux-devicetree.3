Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269252;
	b=cH8fIUlLd386QH/G+Qm0J6nqG5HFM3EpsPHwxhPTrF2KFSI4RY+cVqZKgddCtXS6ONSI
	 jC0aUk72oToKAOmJmS4GCSr/1nL6U34FAqFt85ctw4KW9Tz3KZRyGYvPNeoWCYc3/mDWE
	 VDT6Ik6UgahEIjgcIR2PUA7q+brazzUvZdi5ENFvIV8U0nE6uABK3GlNTjMPLWJEh+P0F
	 YAYG35gK+zCBayledN3OX7a2uBwlWcqNCT8SnwJjMnqkMMeFJ1IZUQgpqS4VUPmBrJd4Y
	 tpPnqszAVUdjAyisezH30BoYWzxEwu6SBeWmkyvDDSCWomqX/YEHQ5iPCvDmRahPhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
	b=qhnx2D9iWkkyl+i939MGsMRRWlG9mLLJjcf4vck0vIiSm9JIygmdZOBo/Ya29AalIkUz
	 zO6DxYNR2PJndWo3QnCBr4LXJQJFazLUYLPie+OvnO6iVrF0cbM8m9ajAOlaP6uKTf3DC
	 vJiZI3HYv+qS6DDuSTvce2caOSke99scRCp5JXz3VSy1Cm0r2vk6O5CyWuj+9p8WB5dkF
	 Y+5JvJlTEmZl5ks41VdkywV0xNjFigDDUekgwlyxosjgUhi2e0HPGypa/koZgGQwleoTV
	 UsCzdXdfJLk5MXlbtFWgLyeyP/QhrDofWmi5jRq8QsNx0yXvgLSNqkI4ZJQ/KmasRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9pB0U1j;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECEB606A680
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECEB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9pB0U1j
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so3885919a12.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269250; x=1797874050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
        b=X9pB0U1j3BJLpPFR5Am21M7D01b6KUq6ajxTh+4qPCQt0D3Fer7KefnZtApFfLWyru
         K5X4JTf83+R1OocqYyR0eT0UokHhedG+ruee5ZkoogI2OgibiXpXWseEGdtoGUzt3QfM
         utbHhAWECyRNHepf7+twtuAL1eVRsyrIJR7L+oDIstkrjmKkJkEXLDGcVAy7IiggKvUG
         xz3QoWXGSgO6a8NFDxeY5+t9PJJqi4OnBQIyrSEUSAj8HMqSBXuRSMUb9hoLkOuk077P
         plq6awkjHinY4J1YW0KVbR8v4z5OjegKDP3hnv6Ti81G6vEiM6f+/ZEeIDsDbi6XYgye
         t3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269250; x=1797874050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
        b=QAVoMK5oyA+sRERKMStwRvMPOe4+/x5XiMCEhkpl0WJU41lbMhCPQzxHk8UkBGlV9G
         RFm7uejp7PeJbbRkIjudGcbISHoU9Kbmzf4sHreyVbx2eLlRwdIKxcUIQ8vbmyKPC3o6
         7ugjk4RWCYIftFeeAg+/pFat0CtRsN0TghtCImxMB2dSSO0c5jAbrms1a/MjkVT/uE7Z
         gi9wb7DwVr7OokCwGhaC4w9iwhinKFuvvoSm8ELQE2zVu4yVdh4uHYtz87Lgl7H0vOR1
         sBYXuO9WAs3dSaqo6kEsJHF9W+cUeqs53umbs1Se1lN6MIWsWs0mGHQ05/u1BbtaVHe9
         ND5w==
X-Gm-Message-State: AB4q+uHFbvIjhENumP3gL47dhq0fe2SLafTNkpRd2dklboZGx9FFluKF
	ssBT+7+ziiktV8WALknjkLGhfnA7mI93ZGNptGDdVMAFuzfd03D6JYI9oeaZerfO
X-Gm-Gg: AZFdTZfgnXz4M68YAu9LWCqjWeHMOAC1sIngOYQMqK2XLCyZEiE1oe6deZr13PnwtmN
	K1o8as+odk1Eul3/LJ+Y7UBmIKQT/DMOXsiOTVzeGgT+ANsSf+JXszXOC0bvHB1sNI6XJR8MZb5
	nmKZGEeU1r6aeU6kPj8rOEhx8O3Kkqa2HPaIgQB4d1bLaMz3f1xFjnNcq9negANtZFvumuXjEhN
	R6JGW7rnQQ6kTs/NhsprSySeHHGcxUHzqHW4dgw8M1Q1Szq8P0Bp3ZFGZZSHLTeuyBKcp5KgI3l
	RalYLbrqc3l98h8grzLQCJW3+jueAdxwW8YHmpwoZ16GKfxcvMO3EQ1Eu5mMweEkfXB6xq8yRSX
	I1md8HG4CYX0h83xiCcY+91Ys1ObjwQtw0yNy67Vdj7Q8OB4zIdpbjgQPdtmkJtjCkJ1tKwUSFA
	j9+yd9jim7elyt3X+M0yOtL1OkNA5x45u5Gd7kcTLfj1qSvs4BvpqghOHcdcOwcx0RWcwyCfXBl
	LdL62T5MLxdqhIfFaNUdt7IxLbzOQTws8WEoLyvjx1WUGm+a14ftV8OXcFSXtCvP6wsuC9acyNl
	ni6yYNSucxRUdGcomWYTk67jOlvsfztgnxxedyinhwJ8SbK5xsGwI8i10VUUdqyReBV7AwxkG+E
	dFt1F0erph1tNwyi5Tnp/G+jypxxS3Vyk1YU0xthxSUJEX+WVJZE=
X-Received: by 2002:a17:906:d54a:b0:c4d:2f6b:435 with SMTP id a640c23a62f3a-c55f3ac2279mr438258566b.18.1797269249882;
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 3/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add IR transmitter
Date: Mon, 14 Dec 2026 18:27:22 +0100
Message-ID: <20261214172723.674944-4-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214172723.674944-1-zstaseg@gmail.com>
References: <20261214172723.674944-1-zstaseg@gmail.com>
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

The IR transmitting LED is connected to the SPI15 controller.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
index c99d90c38625..62282e4f28ff 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
@@ -976,6 +976,17 @@ touchscreen@0 {
 	};
 };
 
+&spi15 {
+	status = "okay";
+
+	irled@0 {
+		compatible = "ir-spi-led";
+		reg = <0>;
+
+		spi-max-frequency = <19200000>;
+	};
+};
+
 &tlmm {
 	/*
 	 * 48-51: presumably NFC SE
-- 
2.55.0

