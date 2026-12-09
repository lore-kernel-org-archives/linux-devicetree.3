Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825931;
	b=fH82FhM13eXGnvz+NEFILnhmIFVAT6yJAD+8ZWD81yF1L8jFGc3Nj/kzEaXEgA/7G1g+
	 bZ8yDuEy1xfHo/WQfI1joWmqXMXFAifvNOenEfQWT01ty3HtayaFC/L3c1w/V0soSRI3h
	 fsrkG3zJBhnzWax22e3Q4OCElewkMms8M6eiw3Lxs7zqg/faDo5sbgoeh+j2Td4j/DIvu
	 fEYUo42KJZqvK1WGkbCZ9BZEwElP7+EYDBT6RT66m5mSFpnrqNTprx/w1SSgxJmqotPIn
	 uNoBd5DEgfbNQE27meBx+Lbg+pUU4n+mgCrb4jESFsUi0bqlaE/WINsjWz2uE2WbdrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
	b=wXXdhIi8d7uvcQUDXg9vIeIzjvKNWvs8dSzB5ZV2335/9Ctv+dlD9I3xx3y4BwgbDhVp
	 JvTjcnbIz7SQxBTlY0esQIgjG2hFR6FJf2UvhavCoKTZbbAW8/JvHw5WxOTNRd2PHK7KW
	 Fz9h43Ew6hyyn9LooPvo709iCM8QSJ7hWZ/4Et3yf9g5i3OwJNRxOF1SiD4YMoXOwbeam
	 OZ3jj1uqPFx60V/K46cXctpXE2G1BV6YAMCIBVGtYKrRb2I7yAleP+UOpTht3VikT4hMY
	 u94IY92Ic8ngkjPIFQ7UT9Rj1eQ9K+IpBkncK/gcddepuh1AMnlZAjuQK/h7dt8zUIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="18TCW/L3";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98224606A6A6
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98224606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=18TCW/L3
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b7b706946so395359eaf.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825929; x=1797430729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
        b=18TCW/L3ViUnJkqXz611Pn/oYitbXB1SkAd6WL2Q0p9vDDdjQw9mU9tzW6XBghIZ83
         1nvfo95qyT/iWA0QcnOviy+kpBBqHFsJtpRNwj0/F//H+ASZgjbadDfoFTr0ScMeNdnd
         q0tkmHLR0yxoGQZdJDz5k2x18zt8YzJ+0XhDbtPcHjXGgWJysLtmORJLRT3rMaT9VAYj
         1jOQ2ZhiGQmWYhm8vVfZwd5aE9nCtzigKNvtD4JIAbd+jDXpB2lR66tenfqI5m1S17pr
         jaBwai04iBUthgYGM09D70IbtYbGJPMEMgNfJd7lXytSyLsXAlr3xXGM+ndzqHMnzsEI
         C1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825929; x=1797430729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
        b=SblqkO1zGCw59k9VC0PhbT1XEgHqpDcAawKehX4yMEC5DLYGGam6eVjF94lajNI4kL
         w5eSkwbWXc70fna12S4KkZW3bOn7YBPH+q/Ehwcf1YrXHH7YYlDj1FvGZ5bixVY2M+CR
         PWomPZQ6Li9EcQnbyx4Ft3XrmLFm06MST4uQgSLvRjhkDzECjx/SrvZiwCJKR2EehkwH
         dSAz8aY0hjpxkISCJYwxcwhGu0G8lTnAMFGvPeZxfHKkui0x9W4URin45ZL0XNd/kfk2
         SY+OjZgnj1zzZolh7zc+aevIJis9a+iockUtqF1EIAFlbN+VcoEalLuXwI/UYwUhl8pt
         Sp3w==
X-Forwarded-Encrypted: i=1; AL+hErHh8hVqEYbPafib12h+PHYgAnWLH3QdEaxCm/9fpDI5LEfhB4raiYaAfil8TgXkIwD7SZnIqpjzzrWs@vger.kernel.org
X-Gm-Message-State: APuU4Z9YjD8A17utkYIOrH3Hd92s9PZPRg6aqXxsVGjW89pFsiA8DVdB
	GvKf/kU94sLjF+R1jqpb9GQYXvbT6/nPaeWH5oK7zYUXXWohet7IG53DnAEMsjMOahM=
X-Gm-Gg: AZFdTZdaEjeOeqmY30wcLpxJp2uegCp/4IssThAT0zjlb2Pu+sC4CwDODbkudYoLtmq
	kOJH7vm6eNCRyxmF6HRebnoCG7JynIGtF7MqRb1Ze/EgTDGiY40EtsLkxwAdbSyYLnV/BWzydSB
	ChaEjCyNvQmzy5KEoQTsOeGX87uf2937rVa8iyKJRnaAbdWtCeNLBGmhigKeWRt6DS6T7a5ndxc
	n9dUrX3Na8pe71Bk9U9CGW1vYu2hxLNTf7I4nyIeZ/6FHyPhgFDoA+5yaXo8tox521mUOICiOK9
	vJJwoj/Hh8hqefonL7Pa2e/Ic46Mm+39mf2o4YPp428HHjT1dMNJDKkBu37xAunOvivnk0OjH5L
	SUoKWLhzQLB7xbcjXTudP2p48tczTcPC13rsSNaeE2bNM6FSkTysj8Qh7n8jnCsGPidKOKvEqym
	Z46p1Yti0eVE4f9lcVGt3JUodtzsn4VOcbWuvokc2w5Nts8yhQFrY6e6wG+PAWsNiwNRqKoCzl/
	1o8OXovjotyH2JeqWky7qM4fomCoalRq2tkgQlujDxGd/UB2IGIq4EklLWj61Y44z3PW/aYcNSI
	sdGdLXziEjfH3lZI8WjzAib8SPt8EXga8aZl
X-Received: by 2002:a05:6820:1343:b0:70d:77b7:686b with SMTP id 006d021491bc7-71c299e59d2mr1982544eaf.40.1796825929585;
        Wed, 09 Dec 2026 06:18:49 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2039032fac.12.2026.12.09.06.18.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:18:49 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Wed,  9 Dec 2026 08:18:37 -0600
Message-ID: <20261209141839.1235590-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209141839.1235590-1-elder@riscstar.com>
References: <20261209141839.1235590-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 6cdaf5d235461..dc62fc487645d 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -979,6 +986,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

