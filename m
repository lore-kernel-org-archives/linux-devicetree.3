Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394538;
	b=tpkkTanrWleOft3e9DqbKpE81DF5ybbHkbh1GSXUIHTzEwpnpZ9C6tTFbAclAfn4JImv
	 218c/YINLqCZ/DaVjUzs8TVb4STaYawGA+cdHSMTRb5N+8mQaB/UnsMZcEm2utg0Zm57/
	 dLzKPfy1qYr1mpGrbwBgQ9qBv2vRcKi5eGzzXgD4JeDT8NFVZH15KA+tmHFG1LVfB7Rkm
	 7+MR3k4IL8RVJV51ix2/ZxR6Jb1TvIU7kgn9529/TEeGy6mC8wDhc1XOl4YgXyCsJcZAu
	 Eg/MyyQYJEO6IRmqD/uK7oTjAD153LTPKkqgRnJYd2mfMCQFNABwxyZEfK/PXPl7qpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394538;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=uCqQ+e2A1NSqg+Cb3ruSWJSajTRoedCcfCDAuv5jYok=;
	b=x24jksh52bP813Quady238KDRyDmMEm1PoJzAavjDBwqg5AGGqaLUuHrpBAjr/n74WLA
	 r/VpdzeHB0xDNsv6MZ7tLgfh5IZkb9tt//w85R2mU3MKP/F60JWvUqwG0HlJrwawhxQi7
	 HUsdvL4XjSZaXaubRl5V5mhXw3dUufGdtulEBG9DFxUGCnYayEXcMoN7tG5Vj4/olWaZn
	 Z0O+vcefpA05owf+FgnO5wZKfNL8+JoJIhePVxBGJ5JE1xdMmdzMhNe82t4ipgW5cTFzg
	 ODmrKePJVg+FXcE9tVTYwKGaXRemzICWQhmmVW+XnInIpXGHCvvMBXyevRI/9JjS8cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSh3ziGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1CE606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSh3ziGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1921E1F00933;
	Fri,  4 Dec 2026 14:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394538;
	bh=uCqQ+e2A1NSqg+Cb3ruSWJSajTRoedCcfCDAuv5jYok=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RSh3ziGPvaU9uuf0ueSctslo5hZIeNVHM866jJfWXhIfacn1x3YbtERXYhks7Z217
	 q9jXI8J1L9joF5wJVJTHCc+w2fUHu4ykeNFGe4HjOy2zL4Zq08XZum+c6+7d4qtR8U
	 CG4OKIiQFBcmyRUppODni/UgrK/jGToUfgS1qBhBm3fZ1FpYYHGJsCqaGbNzXofUA0
	 KkgoyyiXzPhHyXzh+8jzsRdtNjzi+/m1Cqe3vA5Qerjdugy/AxTPjlJJYC9/IoPsmJ
	 7IArIdSkOPCMNEOslipKXpMXriMlQEhVUPvb7d0u2M9cEnom2tzKVvuhHyn3DdraS1
	 GUmYHPCa+jVIw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:49 +0100
Subject: [PATCH v2 05/20] ARM: dts: ux500: Use the standard battery
 chemistry property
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-5-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The simple-battery binding uses device-chemistry. Replace the unused
battery-type property so the power supply core can read the chemistry.
Found with CHECK_DTBS=1.

Fixes: be3a60a94390 ("ARM: dts: ux500: Switch battery nodes to standard")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href.dtsi    | 2 +-
 arch/arm/boot/dts/st/ste-snowball.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-href.dtsi b/arch/arm/boot/dts/st/ste-href.dtsi
index a85b2c352c69..459f82134d03 100644
--- a/arch/arm/boot/dts/st/ste-href.dtsi
+++ b/arch/arm/boot/dts/st/ste-href.dtsi
@@ -15,7 +15,7 @@ memory@0 {
 
 	battery: battery {
 		compatible = "simple-battery";
-		battery-type = "lithium-ion-polymer";
+		device-chemistry = "lithium-ion-polymer";
 	};
 
 	thermal-zones {
diff --git a/arch/arm/boot/dts/st/ste-snowball.dts b/arch/arm/boot/dts/st/ste-snowball.dts
index 3b629dd7f798..2e2f787871ed 100644
--- a/arch/arm/boot/dts/st/ste-snowball.dts
+++ b/arch/arm/boot/dts/st/ste-snowball.dts
@@ -19,7 +19,7 @@ memory@0 {
 
 	battery: battery {
 		compatible = "simple-battery";
-		battery-type = "lithium-ion-polymer";
+		device-chemistry = "lithium-ion-polymer";
 	};
 
 	thermal-zones {

-- 
2.56.1

