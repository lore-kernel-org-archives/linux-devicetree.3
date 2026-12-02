Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204061;
	b=Q+AuPTy3X626jROVMXSXzdukBrOUIVDBLkl101X0speSSp2t2PAsRWaseKQM75fJcHXC
	 su3/3r9OaijSOdDQbNfK008YhwxDL7wU2Fjw3sShckqOMHxEeYaCT0XxsJN2wLG5bvLRA
	 acEaj/qHWqBiPysSMFsbugnDqgq4qYQ+MyhvaeULm8H/Pw7mBPxuaPKH+edevC2LjrvXT
	 MB9HU5nxVraWjei9YnK3uMdmP3H26T3I33EAwTSsbJ1XmxcApylp7p55hWY5bUe6Wd6gx
	 Fb771ewPxPXJBLB/BGC8O9t9RYEf7fItRg87oC+EZZfr/pv76UbvSHtLDAKARdMr2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
	b=OFtYPU/0dU+hFWv75ZG2zBFOq7lgkCkeN4PHArnS47ttLFDEjFImPt/pGLjpJ12twCsj
	 sxEqqlAt6n/ThxJDInYbqYCC/Lg5sxjo+Y8gfxjku/IKvFKz1XJxtjGyGV7EMTHh627s5
	 jR7qoIg8eEEl8bRlyBB8IWdEf6lwpWpQFXoEET7xSRQ+5YclwVaPv7XMqTZg36Abxnhyy
	 bdC6Mb6BNjm2LPiPkI34Z48JgFp4taGasWD4LtXu9RjTg+ggZHo83EACOcejhnji2In8V
	 X1oXPjeBjSEXAWNXLx/1VBF8aYkxUuUKrurHcpk07NPawjSl68qe+n2JHI5sOf+Ap9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nljyplSN;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3E2606A32A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3E2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nljyplSN
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so6807666f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204060; x=1796808860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
        b=nljyplSNihP2tLEY8rpJpueaHt5jfAgosiROtpEPyF9QvrjitmgXto73FOq4OrdU8N
         ZIY3tX2O7KAFtxP0QFdwoWUuEuZv80MBVQugfoiiye7OpuUohPuN8nb62vovob8lDowj
         h+VEE2BjpzxdvA2U+16jRfxQQccE9HciB7jrzIB09S9rUUfSUj+oXOHs1tI+0XWdzO/Q
         xZv0yNxHxAvow1cCsrcWy4YITipkqNtvYVEgLwNqpux/lAEmiMoBycjEB0vCYMBoL2gv
         SgSzrAotqxGJKB3vdrpxlgQF8GkdGsCG7LqzbDvi9avWJUu8rVqCgvnuh4RS3OkYMXDo
         BMGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204060; x=1796808860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
        b=VgNPg7vXxIURnGGYMQWVBov/1R6sdqmlzt/AluCnPFmiEV+artrYTtCJ5ggd+zU5sB
         u90HSk8dvv3gUiCjCdx59xtVwh3rvQsKC+kcW/bn4oH6zPzR5eD7HhaHNJ9XDt/bgZtG
         9kCbSSrNCSQYSRvo7osP78xVG6JGsCceAb2xjVFltbYpAbrmRBd0HcEX2LTm4dBa+ZiE
         L6eSrK9mf/0x5NPvGSEJLy4uEwRnrKF8pUAgdC46o8WnT892giz+xFO/Z2PQ/CyMz5hZ
         f7YjvFgcR8/XF5hdmgwgQ8Al8cSrCiGbRLIk8nmWUqNfWZShS2o3k3ShZKqDGHw2JtnW
         q7Kw==
X-Forwarded-Encrypted: i=1; AL+hErEvnTTZD+L18er+eHzf9nIN0XgX3sPAB2NXMm510aC3rbAoq2bCB3kzqG179KKcZrGnZGFHVhnId39P@vger.kernel.org
X-Gm-Message-State: APuU4Z+mopYt2lwzH4Q5vsXJaAPYx1lXdcwtj+q2+i3UZG+BfySTsg1S
	5Zu29V+nr4FPRlM6jM7C79WBPnHev55us8MhJZrUhDlejra1MVOmo/wl
X-Gm-Gg: AZFdTZcIr2Mo8JtVtX1F8REJAu0pfmqyr+jmzf4w6dVngJdGD25jys4d63mC07TlaPs
	1Dt99rB++00rv4CnwOlunIdPqtJa1F1AMAKAVSyD3KAtOUAKBpSucqT48t3zzPhnKYdARdbAQ/q
	5wClAitGf/FVBeLPuAkhowB/NypaXUxrMgjKG0o9+p650vE28uAl3oC2YmCHUi+FMdGo7jEubPU
	3T4+2Vow0QC4PnF1Ve2KiXAOg/8KDVgWgHKAiEbVA4Rlhv3MAoqM0TAHMujoJCaXOubinkCjcV7
	tBxhDQvSzErkSRMVYtBuQ78iyphseLRzhIogvfbuzOSrBkEvVxhVOUGsbdP7wnlZeHOL/mn0pGE
	1mwpFpFGeZq1NjMmdP2E6L1FdBgCNiObg2i2fsdEOe/nN6h5f8dQ16cHmv6Bt74L7b7RZyarylr
	3R2qCUuwmaU+JG7M0u2uzGclIE7lYI3+y5i2zTjidyvJWxQdn3LebNCHCr0ACRA6F2SU82mSeZX
	8SSDT8ngZH7cOkT5qkBFt0wrTtoAlcmaeFRwDhBFR3ohBuMk2vuzEESpAzFmoP8WJXDcvni0LB4
	ZaojuBS3gEQcTfSXHH7jL+XO2KomGOjwrQa5wvdxGbhgywmkzSyeluAa9AASaPUlx+vbLWmUOuh
	HXuDmIhV507hV4d8XZmPpb3s4i/E39NV/F0/duCVEct3cWUiyFwUcoO7ZSSUeZb1F3sU0PJ/gFu
	k=
X-Received: by 2002:a05:6000:4a14:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4abb6a26cfbmr73502177f8f.42.1796204059162;
        Wed, 02 Dec 2026 01:34:19 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:18 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 12/15] net: dsa: rzn1-a5psw: Add fixed frame length workaround for management port
Date: Wed,  2 Dec 2026 09:33:53 +0000
Message-ID: <20261202093357.15693-13-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The ETHSW IP used in SoCs such as RZ/T2H and RZ/N2H has a hardware issue
where the internal mgmt_tag_vld signal is asserted as a level instead of
a single-cycle pulse. This causes the frame length counter on the
management (CPU) port to over-increment, so valid frames are falsely
detected as oversized and dropped.

The recommended workaround is to program the maximum frame length
register (FRM_LENGTH) of the management port with a fixed, large value.

Add a management_port_fixed_frame_len member to struct a5psw_of_data to
hold the SoC-specific value. When it is set, program A5PSW_FRM_LENGTH
for the CPU port with this value in a5psw_setup(), and skip updating
FRM_LENGTH for the CPU port in a5psw_port_change_mtu() so that MTU
changes do not override the workaround.

No functional change for existing SoCs, which leave the value unset.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-18-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-12-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Marked of_data as const pointer to avoid build warning
v2: https://lore.kernel.org/all/20261001154326.754314-11-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added info about the IP issue and the workaround.
  - Updated commit message
v1: https://lore.kernel.org/all/20251121113553.2955854-10-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/rzn1_a5psw.c | 17 ++++++++++++++++-
 drivers/net/dsa/rzn1_a5psw.h |  3 +++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index a768b0545e02..05753538c5ed 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -217,6 +217,10 @@ static int a5psw_port_enable(struct dsa_switch *ds, int port,
 static int a5psw_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 {
 	struct a5psw *a5psw = ds->priv;
+	const struct a5psw_of_data *of_data = a5psw->of_data;
+
+	if (dsa_is_cpu_port(ds, port) && of_data->management_port_fixed_frame_len)
+		return 0;
 
 	new_mtu += ETH_HLEN + A5PSW_EXTRA_MTU_LEN + ETH_FCS_LEN;
 	a5psw_reg_writel(a5psw, A5PSW_FRM_LENGTH(port), new_mtu);
@@ -993,8 +997,19 @@ static int a5psw_setup(struct dsa_switch *ds)
 		if (dsa_port_is_unused(dp))
 			continue;
 
-		/* Enable egress flooding and learning for CPU port */
 		if (dsa_port_is_cpu(dp)) {
+			/*
+			 * Workaround for ETHSW IP issue, mgmt_tag_vld is asserted as a level
+			 * instead of a single-cycle pulse, causing the frame length counter
+			 * to over-increment and trigger false oversize frame drops.
+			 * The recommended workaround is to set the maximum frame
+			 * length on the management port.
+			 */
+			if (a5psw->of_data->management_port_fixed_frame_len)
+				a5psw_reg_writel(a5psw, A5PSW_FRM_LENGTH(port),
+						 a5psw->of_data->management_port_fixed_frame_len);
+
+			/* Enable egress flooding and learning for CPU port */
 			a5psw_flooding_set_resolution(a5psw, port, true);
 			a5psw_port_learning_set(a5psw, port, true);
 		}
diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
index 58690f5f3887..942931cbc402 100644
--- a/drivers/net/dsa/rzn1_a5psw.h
+++ b/drivers/net/dsa/rzn1_a5psw.h
@@ -237,12 +237,15 @@ union lk_data {
  * @npcs: Number of PCS connected to the switch
  * @cpu_port: CPU port number
  * @tag_proto: DSA tag protocol used by the switch
+ * @management_port_fixed_frame_len: Fixed frame length for the management
+ *   port to account for the HW issue.
  */
 struct a5psw_of_data {
 	unsigned int nports;
 	unsigned int npcs;
 	unsigned int cpu_port;
 	enum dsa_tag_protocol tag_proto;
+	unsigned int management_port_fixed_frame_len;
 };
 
 /**
-- 
2.56.1

