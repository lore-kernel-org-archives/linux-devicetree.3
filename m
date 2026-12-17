Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524040;
	b=kHpPI6SKzDo6sgInbmvMfWu0ml5dYfGrkToQTgU04OjqJn7bMbGVXMf91EiKpySlt65I
	 L8+pmcSIyQmJZL/fst+OemVxSTqeNUra50k0WWLYxjIQtYoEfZoEniCOH4+zeKXy63/lG
	 G8GKFnHnHiCHaNhlL8cDP7W3U9xRxkzn15sod1Jf/ZsG/8qOWX6qc/3OjRtD68FNE2i+M
	 j/HZGVjhHN5VGnDJeds865+btQdfubTozUIfsMzW8LiSTIy9SN9p4NBFgdOxCst85IAbE
	 tnZm3LSD1qyrahlks1A5/V5FDzTCd2tNwPOiCXNp0JXTjOJZaEykc8aoPEP8sYz68Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524040;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Soo4L71OW6k6GDyxzeGpPRunp3BEJ+3oHHWaCYhN4ik=;
	b=MLJr41XwdSIoqcdd6uHbryISREwCqW3ZA2Bq+nvBR27ZClqVjng5T6lNWDkBL++pn/Zf
	 sKe2iK//tFN2vCgW5DVzumLzw3Ewbl44ovfmdYEMpPB5PBNuN7ptZ/CW9VsBLqP2kJHuJ
	 ElDuFNibLAeNZfua/A6IvqsQpCrBivJqyjeE03YIyFHswTLDR1BX0FD7d+0LUFjRIvZNJ
	 uQhvbLZ9iTGKqYVTXzpnqHMeuqHuueewOyo1gqFkxHLzodYtvdWdViHzIM1qS8RJKUWss
	 1vftT6+P5fxm5ehR11Znhqr3Jv09Z1j7GuljozHJzH64h5UoyqeWQ7JDlKUlDySJLeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VNAKc/Za";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD15B606A6A7;
	Thu, 17 Dec 2026 16:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNAKc/Za
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524040;
	b=nss3RPqQDr3Phj4Trh6KOGlt4fJxSXqPgCMJUCkCHM14o68LHC6++3kuB66u/QTliIkY
	 Jca3Ow/WKFtfXxnWBpnmxYty+79CkZQTSrenCPcPy1F722fjuDpqOhI6I31wmrzY2k3HO
	 Uh79w5wvcbMLB7HIScqyZXIkEwcGuMpE8YXOzqk3ieUaBcMJI5x/mBv1J1MF4pUYrTQud
	 MhVibXaaYVjXP8c5Zp8zR3bpixZd18lG3JBN6J/HKmfjnUywbYxZRZnliqemOx09Cluaz
	 qDbOFtbl5AzIvfJNL7sOZ0+ZjDUWrtGi6ZXlhvGTyWJllOzaTOJeAq/DBlI2pMq6hPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524040;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Soo4L71OW6k6GDyxzeGpPRunp3BEJ+3oHHWaCYhN4ik=;
	b=B+4W95k9yBWXSUob9+bJwCl+98NAomezkEWmbRwVSYzCV7NCoE6BZ/d6nFuHKRXa2L0P
	 9me2+wwTOL0I4NsohTmXtfltuUFpxFmrKWD0fPqMgrFD3FWiHH4oJXFXMD0QcCxWN7bQ9
	 xFh+jfF8t9Cilj/tZzYfy1rpFbMNK4XzRNyVR1mSPWVKiTWuw43YaFZG5NRZ6eHhu//9q
	 wbD3wVjoLl2bM/QWroF67c1MUIta4ULFnbzyHiq3d6GWlQFL80cZvIsdkYBO9yIEmvJWo
	 WLROHS0E/MEKviodbPUWbtYyNcQwhlWn52tPa3LEozfef7CFfDmhDGxFBOJkJ5Y77Ng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E563A1F000DC;
	Thu, 17 Dec 2026 16:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524040;
	bh=Soo4L71OW6k6GDyxzeGpPRunp3BEJ+3oHHWaCYhN4ik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VNAKc/ZadqPMY/71IpPARgpOs0IEoCaip9b0qSuepPT1m4DTYGKizOFD7Wd2Ij3Ra
	 W19iRfUlX7hL97MzxDHycvf0Aofjqs6kIQaEMFJ9cbjrnaLaJVelm4khK7cPKLa5vg
	 du0FeHeQmZ4hkRI9LnkDf5vDFn26C2oLVUtlJTdgy1wPnyanJAr0EfEcn/9hSlKPF8
	 Gdp22kPReZ0dmEMvEb3Tjmla3wJVbUlMi/5yzghcWjbpPu6du+nWa0Ir/BAK7zRAjc
	 13FAnuzZdi9mxAo67Oj17dU4czdya+PQRL04ds95znRGLf8vD1kBeRdulXsvinuhzA
	 YT2eaaLWiB2Hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 774AF54DCD;
	Thu, 17 Dec 2026 16:13:59 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 23:13:57 +0700
Subject: [PATCH 2/2] arm64: dts: qcom: sm8550: add CPU cache sizes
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
Message-Id: <20261217-sm8550-cache-v1-2-b658b4ce0dfa@gmail.com>
References: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
In-Reply-To: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>, 
 map220v <map220v300@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524037; l=5665;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=r5bL56/MWelwjbUKXIKEGyEZ2JjtnROvSTF2AgwgjsU=;
 b=qMheCC/hj+WU74r9u417tIlg/9/8p2c3kJNtXLv7SSrO6+hev4u9PXXfLQv7HCxDpb3VLRA0+
 Y6o8i4Zg0OVDmZ7dCt2oJxluGNQrto1ef7C2D8M9lPVzrhmvaCJsNk/
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Add the size, line size and number of sets of the L1, L2 and L3 caches.

Suggested-by: map220v <map220v300@gmail.com>
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 72 ++++++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index db2f2a275dcf..709e9a21d854 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -72,6 +72,12 @@ cpu0: cpu@0 {
 			reg = <0 0>;
 			clocks = <&cpufreq_hw 0>;
 			enable-method = "psci";
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
 			next-level-cache = <&l2_0>;
 			power-domains = <&cpu_pd0>;
 			power-domain-names = "psci";
@@ -90,11 +96,17 @@ l2_0: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
 				cache-unified;
+				cache-size = <0x20000>;
+				cache-line-size = <64>;
+				cache-sets = <256>;
 				next-level-cache = <&l3_0>;
 				l3_0: l3-cache {
 					compatible = "cache";
 					cache-level = <3>;
 					cache-unified;
+					cache-size = <0x800000>;
+					cache-line-size = <64>;
+					cache-sets = <8192>;
 				};
 			};
 		};
@@ -105,6 +117,12 @@ cpu1: cpu@100 {
 			reg = <0 0x100>;
 			clocks = <&cpufreq_hw 0>;
 			enable-method = "psci";
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
 			next-level-cache = <&l2_100>;
 			power-domains = <&cpu_pd1>;
 			power-domain-names = "psci";
@@ -123,6 +141,9 @@ l2_100: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
 				cache-unified;
+				cache-size = <0x40000>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
 				next-level-cache = <&l3_0>;
 			};
 		};
@@ -133,6 +154,12 @@ cpu2: cpu@200 {
 			reg = <0 0x200>;
 			clocks = <&cpufreq_hw 0>;
 			enable-method = "psci";
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
 			next-level-cache = <&l2_100>;
 			power-domains = <&cpu_pd2>;
 			power-domain-names = "psci";
@@ -155,6 +182,12 @@ cpu3: cpu@300 {
 			reg = <0 0x300>;
 			clocks = <&cpufreq_hw 1>;
 			enable-method = "psci";
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
 			next-level-cache = <&l2_300>;
 			power-domains = <&cpu_pd3>;
 			power-domain-names = "psci";
@@ -173,6 +206,9 @@ l2_300: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
 				cache-unified;
+				cache-size = <0x80000>;
+				cache-line-size = <64>;
+				cache-sets = <1024>;
 				next-level-cache = <&l3_0>;
 			};
 		};
@@ -183,6 +219,12 @@ cpu4: cpu@400 {
 			reg = <0 0x400>;
 			clocks = <&cpufreq_hw 1>;
 			enable-method = "psci";
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
 			next-level-cache = <&l2_400>;
 			power-domains = <&cpu_pd4>;
 			power-domain-names = "psci";
@@ -201,6 +243,9 @@ l2_400: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
 				cache-unified;
+				cache-size = <0x80000>;
+				cache-line-size = <64>;
+				cache-sets = <1024>;
 				next-level-cache = <&l3_0>;
 			};
 		};
@@ -211,6 +256,12 @@ cpu5: cpu@500 {
 			reg = <0 0x500>;
 			clocks = <&cpufreq_hw 1>;
 			enable-method = "psci";
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
 			next-level-cache = <&l2_500>;
 			power-domains = <&cpu_pd5>;
 			power-domain-names = "psci";
@@ -229,6 +280,9 @@ l2_500: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
 				cache-unified;
+				cache-size = <0x80000>;
+				cache-line-size = <64>;
+				cache-sets = <1024>;
 				next-level-cache = <&l3_0>;
 			};
 		};
@@ -239,6 +293,12 @@ cpu6: cpu@600 {
 			reg = <0 0x600>;
 			clocks = <&cpufreq_hw 1>;
 			enable-method = "psci";
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
 			next-level-cache = <&l2_600>;
 			power-domains = <&cpu_pd6>;
 			power-domain-names = "psci";
@@ -257,6 +317,9 @@ l2_600: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
 				cache-unified;
+				cache-size = <0x80000>;
+				cache-line-size = <64>;
+				cache-sets = <1024>;
 				next-level-cache = <&l3_0>;
 			};
 		};
@@ -267,6 +330,12 @@ cpu7: cpu@700 {
 			reg = <0 0x700>;
 			clocks = <&cpufreq_hw 2>;
 			enable-method = "psci";
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
 			next-level-cache = <&l2_700>;
 			power-domains = <&cpu_pd7>;
 			power-domain-names = "psci";
@@ -285,6 +354,9 @@ l2_700: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
 				cache-unified;
+				cache-size = <0x100000>;
+				cache-line-size = <64>;
+				cache-sets = <2048>;
 				next-level-cache = <&l3_0>;
 			};
 		};

-- 
2.56.1


