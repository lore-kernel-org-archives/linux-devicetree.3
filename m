Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.242.233.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898041;
	b=NeA5v1HwBAoT3BaNG65noPFPoKDb7vY7fi7kArofze8JGYDflhCigNNgTL5aEDAsIfCk
	 IpfLz2LqjcKEnQeHlaZ9kLbtWo37TmZ5S2zLd0g4LLoqLE1njGVZU8JxEsYH38p3/DLxR
	 Bl1ujzpmsOpzlAJXn7tmN+rHr9TaaaiAT6sA+45601+VQlHp/HbGIPXrxcJvroe1yeqyy
	 fX7pdY8ubS3K0rVKJX7FeI/UyVQTLqTS6CRuShHYEsk8Q2U0REJTpUu1Z2Hi9MXWQC9ul
	 zS7oFIFLvi1jD1dL4Uzw4/QzcpTl2hKAj/t6XtZYcYyAkE29loqPfcQ4aROMZ1UoytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CLIENT-IP:X-CLIENT-HOSTNAME:X-VADE-SPAMSTATE:X-VADE-SPAMCAUSE:
	 X-DCC--Metrics:X-purgate-type:X-purgate-Ad:X-purgate:X-purgate:
	 X-purgate-size:X-purgate-ID;
	bh=c3EMEj11wgapoNtEW4tprBMhNL2SAW8eqB0bKJmFRGc=;
	b=iptqDJf+iZsmha652fRG1OpPiHnx5s0eRQ9cbnTnr6iRGcvb3v1exSchEbKNCUyRwnn3
	 KO3gqmh9RNPl1qeJHLvPrXHHdQltUDXB6Iw4Hx1ln4xtsLkzHqhObVSeTXyaBMF93Ynv8
	 mbluYv7ZxRZ+vwoID9ZhfXpeqbdojwBYxmN0iJk7ChpJ331IAartbKGLDLrdg76xOH+Nb
	 1KlqEz3R9sOPu72Q+EaRYP9UxONumN2RVqx6iLc66Yh88qqyhSagFueWNQQM6Fe4B/8Wd
	 sdDXgAOR1/RJJg6R/b0oZPruyxPfTw08JI1OJTESsvaeDObbQgQy0y1jNFaH2rC0mlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vanilla.pl;
	spf=pass smtp.mailfrom=vanilla.pl;
	dkim=pass header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=DdjRhi5t;
	arc=none smtp.remote-ip=46.242.233.76
Received: from cloudserver3328023-3328054.online.pro (cloudserver3328023-3328054.online.pro [46.242.233.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E352D606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E352D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vanilla.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vanilla.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=DdjRhi5t
Received: from op-sv042.home.net.pl (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.mx (Postfix) with ESMTPS id 925CD260AC4;
	Tue, 22 Dec 2026 01:07:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=vanilla.pl; s=dkim;
	t=1797898032; bh=ybfzHaTqtuLYKFBPDvJjFE0tz1CXNlqe29qqPfgfLX0=;
	h=From:To:Cc:Subject:Date;
	b=DdjRhi5t0JhNSTlGiEGEf0yMY33NV6wxWXiozr9UWGwd5xf0ky/E4kyEJU7Oj4AOU
	 CgeP/nA6ZYuPUKCMPsWtM9O3ICa5jZzRThDPTyWEZlRdwneIu6oi9++iQGywlLo42h
	 jhs1pG3zuoFSCO/aObzsbFZy1y/SHotY850Urrh3ajdnrIsDrGspnKHf4AoOcgXIUR
	 +7BkHASlXy56BBrgWAS510tPRO+AZZD7f2+GrhkOljVB1W+gbBSvK/j6YX/2+5Lus6
	 +KGONOusaA5c6OzmhNww+cz+L8WuYpjPxpRB1eG14B+zKUn3VbTmGhnbSJ8CrxA+I0
	 vXyY0rmGjCQXw==
Received: from pandora.vanilla.pl (77-236-26-111.static.play.pl [77.236.26.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by cloudserver3328023-3328054.online.pro (Postfix) with ESMTPSA id 6FFF9260A5F;
	Tue, 22 Dec 2026 01:07:11 +0100 (CET)
From: Marek Figielski <marek@vanilla.pl>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH] powerpc: dts: pq3-etsec2-2: fix TBIPA address of the eTSEC3 MDIO node
Date: Tue, 22 Dec 2026 01:07:02 +0100
Message-ID: <20261222000702.17279-1-marek@vanilla.pl>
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
X-CLIENT-IP: 77.236.26.111
X-CLIENT-HOSTNAME: 77-236-26-111.static.play.pl
X-VADE-SPAMSTATE: clean
X-VADE-SPAMCAUSE: dmFkZTE4B3H6mx/PWRBAbJQpjFRUyAkNXtYYC9Jl9edyoqfaIR2QMjrH1mQ7CMgZV6v7nBFcxglKYEJLaj1sOzkmSdGdU0vjG6/xD3+8NDHspXBGNj25yI3NXeuABQoOpg+ov+qFWYKK63kSi8SLUVo82fi/eAdUHGO/l7vAyPbeORmH6R+vU+BM2s+HgiDsorD5BxyJ7/PqVSYw66J2biAFFfM86YZUJy3SlpoaoU475qBXtpYRaAEW9iUhyrdIuRJK/QYrNlmUp/J1wWaayiml88KtEP2k/DJAlm3IuKwZkHZzizpm/ms79roc8aJli4vJIG8h9ysJBmIYxFy7Vjw5tWgjZ3onQcGqayiLqL+LT6v47XC86waYUDrcbfr72Ct2hre7MKwfMCYXOqNtphoFFHyj5q1oqM7gmF5RnfAK/YYuvylvHm/EAXHxYcFD8mc8la50Dg7mLsk6pIrZUUZzGnvzQWGtEHP/In18DXcUuL4mnjgFip+fBFL/a+6T+/inPM2NLRsvfVufjKPjTrLUWtS6uqQerH4VnowFRzSlvJod4wA/rty6+klx29US38Dn5vWBNZb/NMZqJ5y81niHH2uypEAUg4rsbJjV+bOBTwFysXHw5dd6YkZ4DMtHJ/rUhYplqv05Lrwzd1J3uLjyy/o+sKylV8TNKEOC6weJEm6Q5g
X-DCC--Metrics: op-sv042.home.net.pl 1024; Body=12 Fuz1=12 Fuz2=12
X-purgate-type: clean
X-purgate-Ad: Categorized by eleven eXpurgate (R) https://www.eleven.de
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-purgate-size: 1846
X-purgate-ID: 152494::1797898032-00FF8235-DE2C6590/0/0

The second reg entry of an fsl,etsec2-tbi MDIO node is the TBIPA
register of the eTSEC the MDIO block belongs to (eTSEC base + 0x30).
set_tbipa() in fsl_pq_mdio maps it and writes the TBI PHY address into
it. pq3-etsec2-0.dtsi and pq3-etsec2-1.dtsi use 0xb0030 and 0xb1030 for
eTSEC1 (0xb0000) and eTSEC2 (0xb1000), but pq3-etsec2-2.dtsi uses
0xb1030 for eTSEC3 (0xb2000) as well. The TBI address of eTSEC3 is
therefore written into the TBIPA of eTSEC2, and the TBIPA of eTSEC3
keeps whatever the boot loader left in it.

The boards in the tree that include this file use the same TBI address
for eTSEC2 and eTSEC3, so the stray write does no harm there, and
eTSEC3 relies on the boot loader having set its TBIPA. A board with
different TBI addresses would have eTSEC2's TBIPA overwritten, and
eTSEC3's TBI PHY could sit at another address than its tbi-handle
points to.

Use the TBIPA of eTSEC3, 0xb2030.

Tested on an HPE MSM720 (P1020) with eTSEC2 and eTSEC3 in SGMII mode
and both TBI PHYs at 0x1f, where the board DTS sets this reg to 0xb2030
(the value the vendor's own DTS uses): both SGMII links work.

Fixes: 56525200009d ("powerpc/85xx: create dts components to build up an SoC")
Signed-off-by: Marek Figielski <marek@vanilla.pl>
---
 arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi b/arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi
index cd7c318ab..55f82ce91 100644
--- a/arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi
+++ b/arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi
@@ -36,7 +36,7 @@ mdio@26000 {
 	#address-cells = <1>;
 	#size-cells = <0>;
 	compatible = "fsl,etsec2-tbi";
-	reg = <0x26000 0x1000 0xb1030 0x4>;
+	reg = <0x26000 0x1000 0xb2030 0x4>;
 };
 
 ethernet@b2000 {
-- 
2.47.3

