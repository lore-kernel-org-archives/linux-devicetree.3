Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394563;
	b=aDFh7hLdF1v9s+QOKt+9s4cGSKQBFwH5SNqRkwkmH+NUDkt6NQDC5VO6BJivwhxsXM2U
	 EFrRNLHomOgz9C+t37nHQySWzhW6kC6TwbDS3AupGF+Y57LHo/TUeSZNmov9AbUaHdCi/
	 B/KtoVyHY7xJV0ZPde5APCDoYSm70KvHoKFkl4r5qDI4feV6HmSU84iju1dGe0MHgFgDQ
	 IsqruOwLPST54zwofFgdxZ790Zu+UYAFFszD4L0GIvdk3rPHaOe62vRHwqMdE1o4C7nF7
	 BDiPRaj7ImXNIe290YVYiMxOwZZk2TzxADPCx0gwDaGSqDXK3INKg8HGYl6EH/xmeEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394563;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=YkR7rY3RJKlUMhLns3kQHCOb6Hqqddr/VHkyKCC57j4=;
	b=dJUlJjWj2rLxc2tCc8TIq0IxTe3RYT6F8e7xjEzrhvLrQBVBZQPOgXeUqU3C/0pvh4TM
	 D9ZWNfUL1nks7sis6I2D6yOd2PwJ+K9KdblL9h+d8xcJcHNGvrsHC4Sw6S63jKz0RUkpL
	 mpzD8CWmGBMwtC2/PHbWfyzGwsQhkb9FUZNfTjeHU58VbHvgS36LBei1K3tTKpVeCr/NP
	 1CCOdXUsUcATnzFWTaHJe1x40fsoJRZvYWKNaPoQeFK1ZcQ9qKb6m8At4TDc9mCmilsfr
	 LFVPZ58xFBewJYN6D3vB4zN9wjHP8ddE9wusY2jH6rarN8CEuUDTzW9l/Z99Ir2mUjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOhHbUoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70384606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOhHbUoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088CB1F00936;
	Fri,  4 Dec 2026 14:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394563;
	bh=YkR7rY3RJKlUMhLns3kQHCOb6Hqqddr/VHkyKCC57j4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EOhHbUoekTC0uKyirLRUoN2pJdS4t1HgJ0BTFh9smHTyTWP6XarsybYLxS++SXcWs
	 /UE2qCF5rrIMdPduT+kv78RGhmsX1IKcQ7XF2bHXcB6tB+Dw49R2K3v+VZFTZ6a3Gf
	 30JdztMwpAipIrNWX6Mii1QLNtGgUtWypBJ+Rcpy+nlzt9ldjor5UsiN0HuNL1cxsl
	 +eh9Jl5HCnFgLbojeue8TLcl4523XDHUHsFKxIGXyKcjtSB3OzJLu+ejrV+DkgoV2M
	 IpaGGbxkhY4LHANDWK36MW7uruTA9MTniDDpKBvdOrF7xjIWfOmr1Ml/mD7m7l2SDB
	 fjSqsJB41yqKA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:29:03 +0100
Subject: [PATCH v2 19/20] ARM: dts: ux500: Move addressless devices out of
 the simple bus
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-19-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The PMU, power-domain provider and static CoreSight replicator have
no register resources. Move them to the root, preserving the PMU
interrupt parent and the existing power-domain links.

Fixes: b557457f638b ("ARM: ux500: add CoreSight blocks to DTS file")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 111 ++++++++++++++++++-----------------
 1 file changed, 56 insertions(+), 55 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index a8e91fb26fe1..0ea34968fd6c 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -107,6 +107,62 @@ map0 {
 		};
 	};
 
+	pmu {
+		compatible = "arm,cortex-a9-pmu";
+		interrupt-parent = <&intc>;
+		interrupts = <GIC_SPI 7 IRQ_TYPE_LEVEL_HIGH>;
+	};
+
+	pm_domains: power-controller {
+		compatible = "stericsson,ux500-pm-domains";
+		#power-domain-cells = <1>;
+		power-domains = <&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>;
+		power-domains-child-ids = <DOMAIN_SVA_MMDSP>,
+					 <DOMAIN_SVA_PIPE>,
+					 <DOMAIN_SIA_MMDSP>,
+					 <DOMAIN_SIA_PIPE>,
+					 <DOMAIN_SGA>,
+					 <DOMAIN_B2R2_MCDE>;
+	};
+
+	replicator {
+		compatible = "arm,coresight-static-replicator";
+		clocks = <&prcmu_clk PRCMU_APEATCLK>;
+		clock-names = "atclk";
+		power-domains = <&pm_domains DOMAIN_VARM>;
+
+		out-ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				replicator_out_port0: endpoint {
+					remote-endpoint = <&tpiu_in_port>;
+				};
+			};
+			port@1 {
+				reg = <1>;
+				replicator_out_port1: endpoint {
+					remote-endpoint = <&etb_in_port>;
+				};
+			};
+		};
+
+		in-ports {
+			port {
+				replicator_in_port0: endpoint {
+					remote-endpoint = <&funnel_out_port>;
+				};
+			};
+		};
+	};
+
 	soc {
 		#address-cells = <1>;
 		#size-cells = <1>;
@@ -251,39 +307,6 @@ funnel_in_port1: endpoint {
 			};
 		};
 
-		replicator {
-			compatible = "arm,coresight-static-replicator";
-			clocks = <&prcmu_clk PRCMU_APEATCLK>;
-			clock-names = "atclk";
-			power-domains = <&pm_domains DOMAIN_VARM>;
-
-			out-ports {
-				#address-cells = <1>;
-				#size-cells = <0>;
-
-				port@0 {
-					reg = <0>;
-					replicator_out_port0: endpoint {
-						remote-endpoint = <&tpiu_in_port>;
-					};
-				};
-				port@1 {
-					reg = <1>;
-					replicator_out_port1: endpoint {
-						remote-endpoint = <&etb_in_port>;
-					};
-				};
-			};
-
-			in-ports {
-				port {
-					replicator_in_port0: endpoint {
-						remote-endpoint = <&funnel_out_port>;
-					};
-				};
-			};
-		};
-
 		tpiu@80190000 {
 			compatible = "arm,coresight-tpiu", "arm,primecell";
 			reg = <0x80190000 0x1000>;
@@ -349,28 +372,6 @@ L2: cache-controller@a0412000 {
 			cache-level = <2>;
 		};
 
-		pmu {
-			compatible = "arm,cortex-a9-pmu";
-			interrupts = <GIC_SPI 7 IRQ_TYPE_LEVEL_HIGH>;
-		};
-
-		pm_domains: power-controller {
-			compatible = "stericsson,ux500-pm-domains";
-			#power-domain-cells = <1>;
-			power-domains = <&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>;
-			power-domains-child-ids = <DOMAIN_SVA_MMDSP>,
-						 <DOMAIN_SVA_PIPE>,
-						 <DOMAIN_SIA_MMDSP>,
-						 <DOMAIN_SIA_PIPE>,
-						 <DOMAIN_SGA>,
-						 <DOMAIN_B2R2_MCDE>;
-		};
-
 		clocks@8012f000 {
 			compatible = "stericsson,u8500-clks";
 			/*

-- 
2.56.1

