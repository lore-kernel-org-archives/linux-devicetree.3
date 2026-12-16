Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403052;
	b=HrPza4NKZfH2H27OsrP4Fp12ie4i0G9V81LB85Rz7OXZaP1cIV+s5bLiUcf93zyuthVX
	 dicU79Ud9e1XwiqvknhnIjtvdc4YaHi02b1LlXQEOX9YDH+2DYPZ28PdKdyNwxcxrzeKf
	 y7g2W+Gm+hA1FbV9PfKRiXo/5kribUOOn+p2Jz9i/MQKn7PctliEwrZmPtDiA8F4TC9NT
	 rUjvKTWmpXWz8PXqXhE771UVAupuetbayFxXmnXh83LwqXISpPB5DAKLqB1ehYPgi3XsK
	 OT7qK6OSxtnwaQ9rzmM/MRKpunljQaojLsw7l1alpv+4t+IH2s5Wv/i/Reg5DzUvunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
	b=wgdYcUzjyTXh4XTi9EuoFMq1YcBySV//qvQGbYAujHH6FaG0ySYVeZjaDf6yAdx8fCWf
	 vQJ68gYlf/SG/f2/LdPlJqRgiVCPRms4hJcrPZgwFw8FuNpiguF6Z6cERmsGhu9it+a5h
	 CjOx2DxgJ5I+79kxEW+elbd2qpP5Ngd/KsVXjMciYtSRTkk99EBRVwIgrNHBG3A6EKVAo
	 ox2MgdNTP7NRc/xXzX8ERzbz7EWq44Uq7ewwcsyPjPtqgnyyQtPZh9f/uNt2Ie5qDVlNs
	 IDs9amPhJ6cHZVioxDkK/L+RBcDCehrc54/2jP7m5Hy+X6TWeJp3EdLkrtuMTL3xLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGLcRRFz;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BC9606A695
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BC9606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGLcRRFz
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so9247775e9.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403050; x=1798007850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=EGLcRRFzO5vyCFdgupfdskJgaCzWKb9oSNe/c/rlu1toFt5SePTTUCVeODNuRy+EGF
         /oV2ej6ejI+ZrJ0oLbYZV/tQnVyEhL/V+xj1W3efTOAyFbNJ6OBzPVdHmNIVI2fafW0b
         DkuM7QvkswegTJs7RJR84mPBpdW/DTJRTV8OQJoaA1seH9XHm5BqteGbwO5o1wDSLcVD
         RyjR/oS7qx6obX7HPcxlCb88zkfowSDzELy/NSoV90rBqGRlk24uGDXPp1Xg8Ng23zPw
         VerLGM/DZyXIitEnXLEpIGwHXZ5bI22NeBhAvj4XqE+phn7ZpKBCEedYs1A2rdgap4jp
         zjng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403050; x=1798007850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=MbYgSZbuYBiipq2cvEgSeCXR5eq5wLm6XEp4guwcs9tguoJcpcwVuA4UsIfoIvYIxS
         AxHP7INRcaPJQLRXJSyIb+MoooQ0YO+OUuDeXAr/gdCLr3uZ/fwvyi7Q1zLYiJnPl8v5
         zGRBctHFamsQ7xr1WRmozva2Dj4441aLle4YQ8MGdKQhoGZRhaMOAUExGHaDOqdBvcrL
         h7EnWBvL04R0ycgYGSA/QA0gWVoGdvSQ+nPedybzKmCMK+DXZegK68DzND8SHfySyWw6
         F6rxuyjlJ+1KMk1/eJL2tPIPbntkVzVh7FML+Ok708CBXvWJJ9ljNwLWE3GnEYS4GERJ
         hgeA==
X-Forwarded-Encrypted: i=1; AL+hErE/EEKRvOXHcYBlJlv08dkRHBwlZmv5WZY2DrKwlT/1uYC8pLuJfoIvpgL/f9mij5eDHkFpiJAJ6sRh@vger.kernel.org
X-Gm-Message-State: AB4q+uF2iY1CzCkyIKpoplW9in8+jRuzNZ1YRVeKtSc/Dx6O9Mahuhi0
	jEvZl3dysCdXmFAKusR+g5wOMvzH/V6LqlwKANN6wyqiW7AA8ywEH3bE
X-Gm-Gg: AZFdTZeD+hnla3CsQFeCPfMK5hHmQm/iIFSGdopeH2akobfxnFBNRbgfK17/LGbyUOV
	jnaAe19GAPh3iK4F2nqW66u/sZX7+C083lRA71dv6pAySa4VVXF81TuFpQY8W59NITurGhqNiVG
	dGqjlch7lzQsVJfaSbuCiI1xBCvSgKfVVItsJx4IGYixuuK0qSPP7xhc1ONh9YZixZwYzPJCR5B
	E5uI4Wo5+K5+PMWBriugNLx6wIG3+ramm/2fC8Kn6dQeFQw9TkHZl8WM6wBC6q+U23rAZyKGTkk
	J/dpyN9dv3aNC9uVmQst+HZsbyaQrqAkyOJTHErIZuiFPFlpGrb48PUmzF0JjEUL8Pw1DHKAcD/
	8yxy4QRpGDQrJXaFb9ufUPV75gt0v+Z+7vHhtRuDAwzfsFfYUvQXQUI2J6kRjFW5l6/PkgicZs7
	A4QC4372eCYwZSEbDHIQPQ/CE1LHgbJQleTXi7LZK76YgT6TiBcMEFqvdlfKPKQMkOB24C1wRzv
	iTIHKFqkyYJYdYte65qr5kqfP5JushXeXsD0MK4/mZ1ns2khlEGHEiCDZ62aBf7aIrHlhpSfJio
	fzuDLHyFbHSnzs37tYoOco4FfOU2SrUSe8GnmiCWsalQk6mIDqdB6xG6CUb2wyaEfLwgvxG2/4/
	ib/bhTAY3N/zWUYo42ZHMdQffJ+OwRG5PoAOuEDiqAX6kzDo3S7Nh0SmP04paEgJNYCKwNF+OZQ
	v24A==
X-Received: by 2002:a05:600c:1390:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd936b9888mr21907985e9.28.1797403050438;
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq scaling
Date: Wed, 16 Dec 2026 07:37:12 +0100
Message-ID: <20261216063717.1771359-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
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

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h |  3 ++
 2 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 4d3195eb00f7..107b2ed61273 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -12,6 +12,8 @@
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/regmap.h>
+#include <linux/pm_opp.h>
+#include <linux/clk.h>
 
 #include "airoha_eth.h"
 
@@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
 }
 EXPORT_SYMBOL_GPL(airoha_npu_put);
 
+static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	*freq = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
+				     u32 flags)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	return clk_set_rate(npu->clk, *freq);
+}
+
+static int airoha_npu_devfreq_get_dev_status(struct device *dev,
+					     struct devfreq_dev_status *stat)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	stat->busy_time = 0;
+	stat->total_time = 0;
+	stat->current_frequency = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
+	.target = airoha_npu_devfreq_target,
+	.get_dev_status = airoha_npu_devfreq_get_dev_status,
+	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
+};
+
+static int airoha_npu_devfreq_probe(struct device *dev)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+	struct devfreq *devfreq;
+	int ret;
+
+	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(npu->clk))
+		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
+
+	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
+	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
+					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
+
+	return PTR_ERR_OR_ZERO(devfreq);
+}
+
 static const struct airoha_npu_soc_data en7581_npu_soc_data = {
 	.fw_rv32 = {
 		.name = NPU_EN7581_FIRMWARE_RV32,
@@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, npu);
 
-	return 0;
+	return airoha_npu_devfreq_probe(dev);
 }
 
 static struct platform_driver airoha_npu_driver = {
diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
index 7589fccfeef6..ac776dc31487 100644
--- a/include/linux/soc/airoha/airoha_offload.h
+++ b/include/linux/soc/airoha/airoha_offload.h
@@ -6,6 +6,7 @@
 #ifndef AIROHA_OFFLOAD_H
 #define AIROHA_OFFLOAD_H
 
+#include <linux/devfreq.h>
 #include <linux/skbuff.h>
 #include <linux/spinlock.h>
 #include <linux/workqueue.h>
@@ -167,6 +168,8 @@ struct airoha_npu {
 #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *clk;
+	struct devfreq_passive_data gov_data;
 
 	struct airoha_npu_core {
 		struct airoha_npu *npu;
-- 
2.55.0

