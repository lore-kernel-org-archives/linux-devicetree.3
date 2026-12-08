Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773546;
	b=PesKbnl9daKZMUNFVwtqGLuyjCoBMHqrXnl8N+o9XJ/CLgPpoog9FH/mFnu5pfRWp2v6
	 GMM9Zy+itThEeWHPazp8czweVDCNQtO5iBJJZf1bQGbjU2cVXQEI1+oLQsG7yKiDazFUc
	 ophVaNWgYvMLX4GKLG57S93CDC5JORcdKx5+eDy8Rd5ugxZlrcTMlEScCvl2Nc8wyriWl
	 Y6HOAncyKxZglsGtOZU2CHS6qqS9W0TrBSU6+NWJXWLyRcmhgDVUtFw2mIlH8pS13HNNC
	 jDmp3w1L2v+25Gju0dhzeKsD0vkHpsItaeFgGZfEB5j7bkQ4o4/PNkBujXnk89GHatA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tNCMkk1ND33RcGjjxFeAAKyU71OAaUwRlYL9VuW8Ggk=;
	b=2sthvY04rX+Owso6/diODmwKiD2ui1qOtfJQnYMPyUhiSlEiPD/bjVZwld0uyOWD1/K8
	 R0a3XllPhd3AL/NeEEHi0nOPShW9XpXyMwQ2i8oEe1rG0axUuoCi05blmm0Qf3MKNgk4W
	 2KF8g9N055+T+vQtma8q9MSOFXI7LOx04ppW7VaQ8LNJt8iG4KAWf6Y0dctER9y4Cj/Pa
	 2sai9djRKx51wDtWVdDRcRRkhXvXw9u91N4vFhjH2e1oyFkek9KxqnAX72sma7TRI+Kdv
	 K6X+DadZmRqXtpnG+qnTjGAEIxPcOis3LQw+odaL2OY87FnZKYWH7WlF3WUlXpDp6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddfVSDnc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65D2606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddfVSDnc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451F11F0092B;
	Tue,  8 Dec 2026 23:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773545;
	bh=tNCMkk1ND33RcGjjxFeAAKyU71OAaUwRlYL9VuW8Ggk=;
	h=From:To:Cc:Subject:Date;
	b=ddfVSDncBkQA2owznXzMM1TMbpjXruOSgnnXYzHn1wEDXo0t3hAEnQAbi23NEPTdt
	 2wq53Fo7IwncertjPIk3XdJAVrLlTe6lm83HqA0ly8vcjNg+Og/c8o2tEcM6ao9tKu
	 ujj8RMgQNHS11pZ1RMzPOqErStzABfJI7hureRGdpYo/jxTjJ/ztxS3ESz2m68TMZN
	 AF3KURT6ntWECfvxHh4fqzCKb6YKCYcgM33WXh8ZZb9GJTJ7nU5PoIcsx771CumjBH
	 dGIfGgilMYWvhAqTLtaHGKzj5mgx/Uq0a9heSNlTwEt3DKKCvsf0ReP24IJKcey2WB
	 sTexRBuqU/skw==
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
Subject: [PATCH] arm64: dts: microchip: sparx5: Disable switch nodes by default
Date: Tue,  8 Dec 2026 17:45:39 -0600
Message-ID: <20261208234541.2804592-1-robh@kernel.org>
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

The SoC switch node is incomplete as it is missing an "ethernet-ports" child
node which is required. The node is added by the board level .dtsi files.
Fix the issue by disabling the node by default as disabled nodes don't have
to be complete.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 arch/arm64/boot/dts/microchip/sparx5.dtsi              | 2 ++
 arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi | 2 ++
 arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/sparx5.dtsi b/arch/arm64/boot/dts/microchip/sparx5.dtsi
index c1fb5f459dd5..53e8d226af6a 100644
--- a/arch/arm64/boot/dts/microchip/sparx5.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5.dtsi
@@ -478,6 +478,8 @@ switch: switch@600000000 {
 				     <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH>;
 			resets = <&reset 0>;
 			reset-names = "switch";
+
+			status = "disabled";
 		};
 	};
 };
diff --git a/arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi b/arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi
index e60acc74e822..bf037bc3c355 100644
--- a/arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi
@@ -715,6 +715,8 @@ phy64: ethernet-phy@64 {
 };
 
 &switch {
+	status = "okay";
+
 	ethernet-ports {
 		#address-cells = <1>;
 		#size-cells = <0>;
diff --git a/arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi b/arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi
index 196868898f49..8a5351f4a76f 100644
--- a/arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi
@@ -357,6 +357,8 @@ phy64: ethernet-phy@64 {
 };
 
 &switch {
+	status = "okay";
+
 	ethernet-ports {
 		#address-cells = <1>;
 		#size-cells = <0>;
-- 
2.53.0

