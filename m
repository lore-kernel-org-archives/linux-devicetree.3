Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773557;
	b=wnzlZJT2dkJAF0cWFlG1B2Su7OuupIu1rcx3VmHcMReqM5HsEOctAGWIFOliVrx6yh6u
	 DD64S+dqxbJQfMOesmLBpfkNxw/4nqcY8IOE/kCJkak5psILkw9ADlqJHNfQMckTRBDSv
	 j4yIBVWEEBxAdXAfa2poeeYHXQNcd6J3oKYVBY5eruhajLog/ZZu8JIkdg+VjDWHr2u/0
	 aMp8k+LaXIJBUX6/L3qFEbk8EGWTk72NY1XdGaHazu+W0kQmf/WwLdH1I3MuGyXVq/3/K
	 s4zPwxjgtt94pOMMm0fOyygR6H5oQPZkkU1WOEn003mmc3xJkevZm1KoxXL7P+47rAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mk4O3uRVgek4LENBSroBahNTQws81lgoUowHMIkBjes=;
	b=hubaq4Y4Nang0ExI7kcdGESGqiyGyGx5nnYUMw3xmd7EKExgb924xUqcJZMHnVyF8JMG
	 /XEmmfd9/D+RhGyUJQB9wwSx/8B/XbZ09T/V9RC9ogsijU8rmTWMdLvcfH6p5tAs5sNYb
	 t0xH8gmEQCDAa+vyMjSaC3QXhg50/fsfLKz2GpHFX6fH6KBFlBm9NOtOM36znItWxKcbf
	 sDH9vTWcSe60rouhDw0Xr91zG6GY/fIjyHwlKRWX2F1tavCcYh7nLFG7c++cKnDBh2r2i
	 nb/W/dOZ63ovol6nGy9YPtf7akBp5LanI+kBjAwgGGna29CA9n5A/FIXvOQofO/5JnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9JgAOhg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4BE606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9JgAOhg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB4C1F0092B;
	Tue,  8 Dec 2026 23:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773556;
	bh=Mk4O3uRVgek4LENBSroBahNTQws81lgoUowHMIkBjes=;
	h=From:To:Cc:Subject:Date;
	b=m9JgAOhggwdFe0xIa+p4ODSDMo6/qnSIg5c0jIT0xxOWtXr2BsPMQ/XENlKUzq/T2
	 AByiGhqkTY1J+4Ra3pIx655xVLo9HfFe8NmL/zTAh11jm4S6J7HIY6UENE8KcIOOSQ
	 nSDFBZ5/AYA1JaiuRFRBKVPijZga0bDif/i4LTev0OF/Jf/O/pIg6uXH6xhwkBrSzO
	 K+NLFhxtrv/kn2AlOJAG5B7n+JlKxDF/IFWlg5xiPHGQKOJoxShAWfxFqASDxrunfn
	 rlBc0+yGJaNaGt4muePMz0yFyhJAcM14ax/+89gMqJRvC1BqceszOw/1EQqPuqT4Ti
	 SW3dmpbf+/g2g==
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
Subject: [PATCH] arm64: dts: microchip: sparx5: Correct switch "reg-names" entry "devices"
Date: Tue,  8 Dec 2026 17:45:49 -0600
Message-ID: <20261208234549.2804894-1-robh@kernel.org>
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

The 2nd "reg-names" entry should be "devices", not "dev". The driver
doesn't use the names.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 arch/arm64/boot/dts/microchip/sparx5.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/microchip/sparx5.dtsi b/arch/arm64/boot/dts/microchip/sparx5.dtsi
index 53e8d226af6a..0b8b574d0b61 100644
--- a/arch/arm64/boot/dts/microchip/sparx5.dtsi
+++ b/arch/arm64/boot/dts/microchip/sparx5.dtsi
@@ -471,7 +471,7 @@ switch: switch@600000000 {
 			reg = <0x6 0 0x401000>,
 			      <0x6 0x10004000 0x7fc000>,
 			      <0x6 0x11010000 0xaf0000>;
-			reg-names = "cpu", "dev", "gcb";
+			reg-names = "cpu", "devices", "gcb";
 			interrupt-names = "xtr", "fdma", "ptp";
 			interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.0

