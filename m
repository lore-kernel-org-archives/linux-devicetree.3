Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822413;
	b=dz5Y0b7ZFqomvtfIlx3XRLLQgB15/y50ws/iCK7bT9Dp8J1Exb6JjfxpTkGtwgAiVpOt
	 DiJ4tlrueuKMUpTw8/1fNBiI+V9SwIgUH1OXZOurco3TX6hU9KXrdSmp32c2S38A2l3OR
	 LyVySKp3st0kTK2QUF2OtKY2dD/XCTNm94lfP/buTBZ/pCyncobZUPBq8VoguaNi6NYhY
	 prTMirNXpEtP55dx96b3pG8NcPNgOIoHI+PbHQn3bSAs1pCDpYOcubkUZSk7gFoUXUdXe
	 /gmYWsla3akURtc549SI5y0b6aelYNR14x+Le0w0OBdKKX1q5RPKkGhRzjKgGOHo8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
	b=PmcIVsc/SZKhTxDQSCSHkMrtBImaDPrwkJHVC+6irbwClpFZgubkj/2/5LAWCU3v1poM
	 HpCGPZSNi+VLn1zEhxzXqi//+qkSW9Vmk9wQQmd3v44u1q2KKhsJWxcFh2UWQrQY7Ly2w
	 6i7tMqMdu8ivCgkD2RwZbMf5MBO1BGlqO9mgCnLELgwKJysxHgBQBl52Cs9jMl2mcpkZV
	 kh0H1WEraqVi46vUHWtGBf4IG1T4JtFKKvaI6717/zg0tqPlVMqABJS2040TFeUpqSYkI
	 Ar0Hr7xZF/HvUmIMfbjgTKaKD/TxJ9lPJcqXgD5lf3sWVEWsRJBCu80ltR9HmjDwP9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NbgV8b0Q;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE076606A6AE
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE076606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NbgV8b0Q
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad5f20016so526575eaf.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 05:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822412; x=1797427212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
        b=NbgV8b0Q5OEsAgB3Sxj+BEpKR9lTqAkDohYtB4PngKK4MM78Mww4ENP14GeBbUCkff
         XowXJ61WDqO+nmF5K9inHo5Jvna2TWGF2L7bvSaLdo4iyWr9GyYm5LE9uzbsvr5ECCU2
         uWgdKTzsnjCmHQ/e0nIUrJ9JK2zy9AR9wrORm+UBzm+ADwwXHkWYe3FKQEW8s0Lx0K0N
         wDd0mHRQ2lmnsULxOSwH88QtcLU+B2YP/+h+cmCZouBVVxgsRsw0L7NTqNWizyZCagpv
         4I6o96c6Vrpy/f/aYz0CF/QMD1GzJm6/9dESof1xVWPx/DJxN5lYoOOJZVuuR4Pn+TdO
         N3Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822412; x=1797427212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
        b=AYjPAXSszELgKwP8jTKs6OQcSEPAKbWx6QMcxFQG5pIzAXhjl1YVk/KgYp0910rH2G
         eZxP/Z+/ebist7JS4fNTxj+6pd1xxmT5KST2bwRwv5U3esE3CfippmV3CByxgmVSvtYA
         qBBFrDtnbIZiP+Ts3MiR1RP+jRgbcWU1514e8bAoAIkvQcW24akYf7BST4vR9lplGLa0
         xjNhJz0YczOQ+JrDtZzpHt4knn/LeGpkkVjMyGNkSllbZiTiGKAadBHkl1YmLNihLUHJ
         o1Ib/AkNxuJcBD3EMg8fEh/1u8y21kSRKZVYWOkNKbkVFN7YjhRM2DCY5LsHJdDUetBm
         Wz9g==
X-Forwarded-Encrypted: i=1; AL+hErGaxbVOeUmi83LhHPs0BfjFDMBQd77RWflAp3lxG7FxpJ1XjcLcTFphRQAMZEvNYmnza0vNfZ7HTqlj@vger.kernel.org
X-Gm-Message-State: APuU4Z8UpdMog33LvVsLGxJtf+nyCycN9E/Rno+FVWo3ib6ZeMHFKnR+
	oIpztdfwU31CUJ6qutLRdA/nmnASf5v4BdmRcg6Tq0cnDLiU66Rq9uiPYyak0J+2Eg8=
X-Gm-Gg: AZFdTZcBkmpLp8t7H/VLRt/N4MxPddHXd97scG30W2mjQtonSJVMR8tqkZbRrsy4Srg
	va0VMYdSzwSiJJ3sHJG4EYpf61SY6iQx94zLJ4CHdifIWJKtnnumgyuyjL9NYw/JoaLwM3KBiHi
	X8jwm7U4ZM0Agbnt1/lbZL6BWqYtqQQQtWHC/ha+uQDuu/1fNGsU5nwOuNsqoMF8olMOBYd8z7r
	Ps2J177bGc92Vyv0ym78yMfKRFAS21HM4A9yAIokuaTP2DOaRN8IqtW0TrgzDPdLZ+l3Yeil6Y4
	J/aeysCeQsMu2Z3LhfZsukz5hBmlKDtvYn9tWJkVFCJiezNfYu58R+ISxkP6DLHA6D7q/GFmMH6
	TR3Lu0zxp/8DhAVQKK1eXKahYF2PpXQXOKRwmPDXviYHWQV4iORVHZKjKdfSjPTEmIGHVjo9pc8
	phKIcYT7JVFd1VjNTaGNoIOzcPc4KTWqdvxl1KSDgCmSvvGMk59nMu09esHrheErlOQaHR6Y2dP
	RG3GCoVWLOUH+7W9SEoDZXg6sNLBUD9ltQQoDWts0/L6BHJxjANTppV5FC4wG5UW1VWot2Q08TE
	TsRiUu50W8XsY8/3yRXExq8Y5O9nUkUqX/i0
X-Received: by 2002:a05:6820:a70a:10b0:71b:87ac:6ec8 with SMTP id 006d021491bc7-71c2959368bmr1310031eaf.6.1796822411960;
        Wed, 09 Dec 2026 05:20:11 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:11 -0800 (PST)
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
Subject: [PATCH v6 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Wed,  9 Dec 2026 07:20:01 -0600
Message-ID: <20261209132001.1163105-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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
v6: - No change, but Sashiko might warn again about an address mapping
      issue that is resolved by a series currently out for review.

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

