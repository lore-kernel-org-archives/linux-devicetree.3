Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765243;
	b=b1TkTaJCcd6riexAzl7mkZsHl+OOz3RTvam3Rvfqkg8DzZFpCWyR3Tlu/4NxYP2HkuI7
	 W1b3vwsliZ8+oluyMri8EPwlp5t7CHV7npRvMJHHPhBHFdz6Bb6eYqzKY/69HMbCXnyPD
	 zkoNNwrsdE7FBHeNxEfcer3UOQV//9/dO+CN3t7HRq+XlI6bOcQpXOBxU39YHyLuA9T8L
	 irEJqzLb7aAG0UT/y7be7WDu+0QEJMjSwOX9+Sbfzm7hfaLJbpOfSFy1G2WLnsvc79eOd
	 xFA3XrWp7naXK88sZMvMI7C1DrPcOIq/0/ckVnocv1ve4kF4Y6x7NLU6UTkAp4s4GPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xfn+PWC+KRcPDJAoUiLLplRiNFGqHVM6EudUzYIBfG4=;
	b=ITNKf4YGWNy2J47L8i87fhEAvy1aJ70Yk+2/mIdhSGyPz+AFjjV2W6AW29nQ4ITWXazl
	 SdErmwBf/L4kuQUBsUsRI96kBkkt/mZJ/M2wLMuSJQ5sCLbhGhjYXyBbKm7/g/QInVggR
	 PAn5MCx9o0EgW4jg5w3npFbW0JS74zXeYbRX7oHsp7q+oUxDex2c7Tl918SF/fKDuGUGx
	 MRwCcKr7Hyed3imj4bhupH3OLWRJZ8PWaRWf9NwpwY+4DvYT+Bmy8WX7Rxlg6JGlojQsf
	 fpQ7UURdgKfo/GYTexIIG1wIX8xMcaicCDsrx1LHrSp/QLGuLsyTxP9iiN3eJD5kD2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEI+lncy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989FA606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEI+lncy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DBE1F0092B;
	Tue,  8 Dec 2026 21:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765243;
	bh=Xfn+PWC+KRcPDJAoUiLLplRiNFGqHVM6EudUzYIBfG4=;
	h=From:To:Cc:Subject:Date;
	b=XEI+lncys7LL5iWPcY4QWtmaGlSXHO4wjFEKT5vtYqQ5Y9Y4o53UYd4XVzDHpDg8H
	 4pETyf389JAOgSpt7TuE3F7vqff4upZd5ld4i0jNZ3yv3v1elmu0biXAGY2EG3W8Mg
	 WHcrOzoSquuwvvOv+e0pNBdUvPzdaniEjHZ2DPPvoCtfQxAyPhrsSOyj1xITe4N5OM
	 nekoTU0UWceDCqIfSbG3+4GrZokHoAk2Q8vauoHJVma1HT5C4AbvQycKvPRzVRI0WL
	 W/6jt7YR/MIbYrSZUhpKEhjWIra9wk4gnpm9LY58dQ1W1pXRv4erBio5Nz+vvs/yYJ
	 bPJ08qcbC1yXw==
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Conor Dooley <conor@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: microchip: sparx5: Fix spi-mux mux control
Date: Tue,  8 Dec 2026 15:27:14 -0600
Message-ID: <20261208212715.2577794-1-robh@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The "mux" provider for spi-mux mux-controls has 0 arg cells, so drop the
erroneous 0 cell.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 arch/arm64/boot/dts/microchip/sparx5_pcb125.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/microchip/sparx5_pcb125.dts b/arch/arm64/boot/dts/microchip/sparx5_pcb125.dts
index dbf8c1d48a02..7919b41b020a 100644
--- a/arch/arm64/boot/dts/microchip/sparx5_pcb125.dts
+++ b/arch/arm64/boot/dts/microchip/sparx5_pcb125.dts
@@ -55,7 +55,7 @@ flash@9 {
 	};
 	spi@1 {
 		compatible = "spi-mux";
-		mux-controls = <&mux 0>;
+		mux-controls = <&mux>;
 		#address-cells = <1>;
 		#size-cells = <0>;
 		reg = <1>; /* CS1 */
-- 
2.53.0

