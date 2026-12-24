Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798155074;
	b=Ez4B3RXQu17HJnbwIvOYfXcyg+5LEobIk8/vbtmm82qnll76803S35+oJcciVWfH5ojO
	 np46K4qOhYY9/vKu23aB+7FdpV2JO6A8edFLq01J0xT90MTG6ix575cQJTMenPgGhUMeI
	 SSTMm6S7GsRi0H5JVBnW7QUg2QlY+Ip17XfwGubSIAFp/8rqIVbtBOn3igQLSxWhRsQGu
	 TOL+7xU3146ijtOfedMK35OAWfq00yaX6DfhGxEC5hk+xpKNi/SdLGE4Aw1xOaqGTRkvX
	 g9Cj8hEYlKSRVS5OIfNfzX9kNlOckB0YgqT71cUpokdH+qeuKZZHlytBzE+wOfniFvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155074;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3oAFfWAnrzHqvoTICE43MzUd415FMl9B9at66ZNi198=;
	b=20t/8QUnpsX+JAPDDQN15Kqcaz3oPCS6CIeDSwtv6DSaAMkH3h2QKortZqYI8XO4VGMo
	 mxO7Dm7QqQXhOm7UiwKuo2bLTbouKkReuhZ0l6tCBWuP/mFXNWXyXQkbnf2T8+k1VG0Lo
	 SxKnVuVJtxvmcXfifVxtJKE5Gc41zF4ESRJstHdzUJD8cTtOiLARjrj5PqMPjuB0H9zB2
	 DI3IQ67jOF9hRLCmT+GGCfMCuiiNSarJyRbVFRHakQAlg5Has/A1LIbAX8py00d6guhIG
	 rPBemLZGweNrZZvp6lDyZL7DtXJyl/Vj/hDC0P1HxTD3JWOc9GKHmAKo/YU3ZxpUzRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQU+eKPg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB9C606A31A;
	Thu, 24 Dec 2026 23:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQU+eKPg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798155074;
	b=3FkgHfM8Y46RhUV6/QROCWKvkk3X1MzultMZSSIxHkvCTUYXx/6qA7gXmG8QfANrf7Aa
	 LpG1rKgBnDARVPKyEgCfqyOCivemQO74VdOt9fwmK2hxgmjg2ccoeqTMM1CfXtIa295n/
	 mxFy5K6IfvdoZyFkvdQ69YhkR2dcDpxgrEUUkznBobZX8C9UbpK1vKmm05ZK/ZIvU04Ef
	 ce1n6fMQsnHiZjkMB1DGoBg8mv+djQs/IRQKQdrFpweHEgv3+aczjTeyxF82CMKN4qrcK
	 CklhAMZm5TP6/HHVaDRBpM8MZVgy8cc5rgDgCtiH6IVpmWK30qyhUVldbKN5XezRRhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798155074;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3oAFfWAnrzHqvoTICE43MzUd415FMl9B9at66ZNi198=;
	b=ijdrC/sxMLYA1Gs8KT8dASK+cyESPMDG0Jq3koz4fK644WvY7xaurSTEsTShwxrau2Uo
	 g7C1ysRPWEyZqCvNF+ru9w7iuQWPM+oFl/FBTyigwhNjKEbCx0pU8xi21zSSKWZeoZZSx
	 6dOIeHpzNcWXUm2X8MgLfrau72BgQe/NL8Dow8OjZQEtWox4IgjqGrHqpZMSb35wVDJ3g
	 7PumG8CoxNM8EwwDUnTHnhH4GwBjGQbhG6zkTdrgGyotDGU4RS71KPGZwW3fInE+vWryV
	 X5Pw2hQbF2FRRIqOX8F2RXYllrUhIpkWV1VnAV9Q/FAHSw6vkgRgw1nk67kJ5fliO2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4F5F1F000D9;
	Thu, 24 Dec 2026 23:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155074;
	bh=3oAFfWAnrzHqvoTICE43MzUd415FMl9B9at66ZNi198=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TQU+eKPgJpDe2caXBzeU24JvesfXKEi4ilocWsCXZsiFwFN7vg2MYGy7BOZB21W7u
	 c4BaAR6NnB/6cmL1MT0xqTMIov5Of7c3oHyhhBQd9umdcAGWe90ID9FaIPAbUcGjur
	 bRhXET2XSndPFzkCOxWidDrS3A36bEB/IuLmWRFgxA98/x87m53hoXt4nmvlLMJIzL
	 rApwEy3nus6vyO6tlmYXnGPV1KcJWROWGTC0Hl8SYXXAjH8HzQmmRd93UV/58jjWKU
	 dfVymL00bCX+UW04zXU3XWF2IUWiQEuy84tFXGz36xiGRC64jFztnNo1kIZkFQfRD8
	 B8ap23zEnoXzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31D0D57713;
	Thu, 24 Dec 2026 23:31:13 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Fri, 25 Dec 2026 00:31:12 +0100
Subject: [PATCH] arm64: dts: qcom: sm8550-samsung-gts9wifi: Fix UFS PHY
 supply
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-gts9wifi-ufs-phy-supply-v1-1-cd395795714e@dxdmail.cc>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSQqAMAxA0atI1gZsxRa9irhwSDUgWhpHxLtbX
 L7F/w8IBSaBKnkg0MHC6xKh0gT6qV1GQh6iQWfaKK0LHDcpT3aMuxP0042yez/fSMqarjCDNTa
 HWPtAjq//XDfv+wGMUxJNaQAAAA==
X-Change-ID: 20261225-gts9wifi-ufs-phy-supply-e176b56d7673
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798155072; l=1957;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=9HtKPWIa68ox6N5PfGTRN02aF8ARWKy+d6N6tw3ufnc=;
 b=fUrlSjAz7d0duaBYAB57bbGRNgZwSvJpiwYV2CFwZkwrRTLrsDZ11sTeB33ZJ/N+e2f//XpDr
 LJoJbuFrMguBfHXCBpKHgo+XYnHjUnWhqZuP0IMY1ELDS8EKV7dcA9e
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The vdda-phy supply of the UFS PHY is L1D in the vendor device tree.
The board file uses L1E, which is the PHY's QREF supply. UFS still works
because L1D is already on at boot, but Linux never enables it.

Add L1D and use it for vdda-phy.

Fixes: 095234e83745 ("arm64: dts: qcom: sm8550: Add support for Samsung Galaxy Tab S9 Wi-Fi")
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
Tested on the tablet, including a cold boot and suspend and resume.

The display series changes the lines next to it, so git am needs -3 if
that goes in first:
https://lore.kernel.org/r/20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc
---
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 4416d481eb76..43d7e2febec5 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -471,6 +471,18 @@ vreg_l3g_1p2: ldo3 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	regulators-4 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "d";
+
+		vreg_l1d_0p88: ldo1 {
+			regulator-name = "vreg_l1d_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <920000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 /* Keep the bootloader-initialised display clocks for simple-framebuffer. */
@@ -983,7 +995,7 @@ &ufs_mem_hc {
 };
 
 &ufs_mem_phy {
-	vdda-phy-supply = <&vreg_l1e_0p88>;
+	vdda-phy-supply = <&vreg_l1d_0p88>;
 	vdda-pll-supply = <&vreg_l3e_1p2>;
 
 	status = "okay";

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-gts9wifi-ufs-phy-supply-e176b56d7673

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


