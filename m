Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602471;
	b=3z4DYYtcVG+TxF7lK0ioTi7e5p749g71TegKjhpPW7VjTuQpLJiyrzmAu+NiK/0SJsUx
	 Hk5WvdWVgo36n832uU4TAcQ4ATXj6yMq4GrSCCKn1stbQlA+zqVybK2+8NRLTTSKbpy5O
	 iy+oYqjCOpRTVtMKcKKE3vAQGvGAgzPGB3lN30cw99qov5WkpptAjx0V4yZdeJyNH5HcF
	 YLjh378suKwvQ1v8BKUrwHuJqMdp6ncfaUGv3/aH5Em9aZ94bp6Thfo+BeocTWAKF/QMV
	 F+YF4/ilewUb4L7Qwj3enDsiDIDw/Zu0OQIfwZIWpGka2QNma+sZeEpZMCM23kHgkpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=;
	b=LgqXXcdjqAWXw/TYLAqq45hlD05apNlh/05b87k3cAzYeBDHDUYLdRhNBJqNLeC4EY+e
	 k7urRf+NfCgEDKxsKA+uvB5QPeh99bdaKRTlg071IBo2ZYlGB82Bod39/5ZJh8jKr9CR+
	 Ru/8qYvSCQE5yE7WzO/fqF4sF2gXjfSZeMmrJjjBoUGWEKjJfCdW9cWklxiQzstGY7vNk
	 hTd371r68qW1w2E90g84QNvLFMOjLPwEm3zqWqaFKVvefl+bDuBB7H/IlkdRJaXk+cWiW
	 Sj0RBYRjlXf1NrfizpkAI8ghWN/d/T7Po3zScLi6q9A8pa+ob/9+g0qzkgPgQ7Sql4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hbseRt/K";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10931606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10931606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbseRt/K
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3040160eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602470; x=1798207270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=;
        b=hbseRt/KsBYtnPhJenKk5KnvsMdGQMfuz7NFPp5H3LRhXcs0bs9WlsXISUeJTG7NCv
         9ugKmhZr1bJMb8jfwrCFhKC11wZJb7R2STNI8sOyn7NGXI49Y+OwdzojNTYXuVI6GHQ5
         BothGY1pBagqoDuyN/M7eH3KHf1JxAEHjqzMOULkQCY5Pkpkkv+5gAi9BdmNcETmWlbb
         XxFkDB+t2F1JdwgJZkXE1jSBzxk2yqpGcKh4jmw/Lgoqdi5xknCJAHxWYTelZMNm5uTY
         mRH4aeWOczek0at7kbrdDjebjC4sEsWnRmql9TqMdg8tK0nD0LRRpk9EExDhf0L6TGBL
         atuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602470; x=1798207270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=;
        b=KLZqqqsLVkUahYGdT6Qc5QR1pfYZDwfpErsyKGVDeutxigtegiaNMGx+JMkIsFDIIj
         WHaxXiRS8qqnl5WVNkvM+W+gfB3rRV2SUvwwXVPI+sPuSH6jT/alGx7tC9uWHE0bTO/s
         9ZNgV7PDx5mmV5YBHOyJWzN7rI9JgZvatghJ76kKX+eWAFycsL1uSCY5qIamW/0uraz7
         IYsp0d9YscQxz0O2unqcllrBYBzX0BJ7rUM8pb+BSWwbLuM+jNPOnpA/inmwp49hc7HE
         jrkUiAekIL1L9n8UQeuSw2tJwDxnyI37JPK9IwBX7X9BW9O1PkjIcECzTlxuyJp+SbX/
         GtBg==
X-Forwarded-Encrypted: i=1; AL+hErHL2VuAH75L77IfLS7V7EWjWRDVPEuL6TEYd0jxazzs2Jw3MLpTbBLL56iyMCmW6c6k1khgUPevuouI@vger.kernel.org
X-Gm-Message-State: AB4q+uHLCaPijrHXi82RUQPDPkigtQB/6wVleGod3DaFEx8ynDZf1qth
	BKzDWy/LQd43dgRUaTUMABM6+lgzJTenHnbC7lFLpk8k7Wa/n1JlzVuG
X-Gm-Gg: AZFdTZdRG0wbw+7Jinbaw3/ajn7BUhzAbOW4ncdLWpao2RvB3LjQDO9pSrhKaES9APd
	HKQfpI3xPnFLMTPPjEWoN1BTBKK5W8ikkrgWgjuiNtgkwH/SmdpYAs2zKvnJAz+PvoZYVyt9DUJ
	13DfKIphJP5ivjSJcqwlm4lndlxs/1m78g49j2p85IhTga/hrEZYa/gnnJUDKuo7qhBWq0qHARY
	WQh2LEwKmPJBjDBgZQAV7hJTb9tw3cvvOyjewBD9QiDv+wQ2nS8eQPOD2Qutj2UgVXEQtDSFElC
	P9yjfPt46a4bLatsHSGYVXXAWi1YmvGLatFsW3nG0VIEu20NLkJ9QI/XZlq7x2A/4cuHYQOWvfR
	B/JTfcrLeHpySURymEZSTk3mSSEMDjK4mFGkTB8ppybXDduFH40apoxqfQd88chYKn0hs9QmcV7
	K7zDyuOhbXCjv3lZKkZPV4V51oLoT0mPK+wue/HSIhwS0d4h4TkuYvhesjVttPNme4V80/Zg6q+
	dCcy3/hDf5ZzQy6jgcPBxj1C2JzAh/S+bXt+Ok32p/IxXLIrVFQa29CGcVFXz3MS7CdUaTaxXxA
	5wKHVUa31pfwwdtPN/Ny/73TSRGeX0h2Nwy/QveLgdjF0FesSQMLnZz4Rc8xyGcWW6ux5nJvGnr
	fqpmNF9U7r1yW629UlJNFw9Xgi9YlbZ4trNJfFkJHIoBN
X-Received: by 2002:a05:693c:2d97:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a84c6396cmr2757040eec.2.1797602470182;
        Fri, 18 Dec 2026 06:01:10 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:08 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	alexander.stein@ew.tq-group.com,
	maudspierings@gocontroll.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 2/4] arm64: dts: imx8mp-tqma8mpql-mba8mp-ras314-imx219: Complete port definitions
Date: Fri, 18 Dec 2026 11:00:52 -0300
Message-ID: <20261218140054.34765-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218140054.34765-1-festevam@gmail.com>
References: <20261218140054.34765-1-festevam@gmail.com>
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

DTC checks the overlay without the base tree and reports missing port
reg properties and unused address and size cells with W=1:

Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@1: node
has a unit name, but no reg or ranges property
Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@2: node
has a unit name, but no reg or ranges property

Describe the ISP and CSI-2 port addresses in the overlay. Drop the ISI
port block, whose delete-node directive cannot remove the endpoint from
the base DTB. Keep the ISI disabled.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso      | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
index 7b44ae0f19b2..728fb4c73123 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
@@ -65,19 +65,18 @@ sony_imx219: endpoint {
 
 &isi_0 {
 	status = "disabled";
-
-	ports {
-		port@0 {
-			/delete-node/ endpoint;
-		};
-	};
 };
 
 &isp_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@1 {
+			reg = <1>;
+
 			isp0_in: endpoint {
 				bus-type = <MEDIA_BUS_TYPE_PARALLEL>;
 				remote-endpoint = <&mipi_csi_0_out>;
@@ -94,6 +93,8 @@ ports {
 		#size-cells = <0>;
 
 		port@0 {
+			reg = <0>;
+
 			imx8mp_mipi_csi_in: endpoint {
 				remote-endpoint = <&sony_imx219>;
 				clock-lanes = <0>;
-- 
2.43.0

