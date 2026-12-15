Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375645;
	b=mnS8Q3qxCy3M5Zh+BNboi+Q424McbHdlTqnFqpdBHcTbvuhNdh5XcthwPD3f6QZTIEf+
	 hrv7nFtmrMstDO8bLQPTcEDraXjfspcXhKiW8IZuSAcQNJBFc7c+xcbvpPqJyLkCGK8+c
	 RgDw9SB3rFHFFc2T1H2JPrQZQ7yofz4Ug1pg+zDItVzoOz2D2bDPsnCaqYJlBy14EMLLv
	 XSpHLMJ+0jvz4JTDpF/8GHjWqctvUtFeQix4BPXJVYoVyYpfkfkZHvvJbqLe18X3OEtSV
	 tC7tCFt2X0e8JTVt34o2HoxulXuLgXTIQ/cj7gmQbCp0/FxHgmeXhrJTRJbebpcdi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375645;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
	b=jTF53sV1Q8Eyp/PQh477vVy6vivWJXPtJ6l8unQKz7gdwoLcbdOqS68WskB09t95n4dF
	 OYj+wdStH7KfpE6qdxQHTjS4QLChSVArmcMwm/hnm30/bE74mF/LiXiZTrZX8TGwucZgN
	 BcciygZpAk6AJ9lOQHW8dvXBIdbovI2nKkZn0sJ6kepdqu08XjDHaE+dM3Yy9ca+Pwdvh
	 MQwVq+YZ9/9VBJGkNY/CvBfrii5WwUSrDh3cj5trsdL41smWFNsAS+4nPk1MTzVjcedM8
	 yiPEFuvui0y0PGqScVxJb4IXHgDMDZGp5qnFVQJXW2C7rZhmLBYKb53wxYQwZDCgYDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E18606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so9123305e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375643; x=1797980443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
        b=F3+gZ1yisy3rm5HIe69tDzcGdeX1NWyaZCjHFTHFplZa4fGi8uMIwxEsnv+fZ42SJb
         4MnZlKFhuqtBuY5y38W/qyTKxXeHHs1tHK44aKV1Q7uq5afPH+F4nkqAttTChgrPmcLZ
         JY4I0NUdEmjxEH5pmWAt8SC8qpnf4gM+pTDXsm7BRzIfDyiD8bJ1vvc8uai8UrEeeslb
         GlmDJ2PQk306vf31tTeZKXo6nmUffvR697AHA+p0T1nlXBLPluPiwfd7u6jmrMfjeYZ9
         fq2l+IGED2aAmVfy6OM80SnYj6AlLxz2T7LOpq7asUFw7tIqFJu/9DC4ohID67lodM24
         fN+w==
X-Forwarded-Encrypted: i=1; AL+hErF08mb1T7bPlwIvOuswiMWVoKgL9xFF5t8mwfNKz4jDqI0IP8/IIPjrACpt/h1TtZHZNxsESbZrPLjV@vger.kernel.org
X-Gm-Message-State: AB4q+uF+2ue2CXQyvDgj4Lhm+L1C8edK1bgDVtdt5M+u5dcadGxoRJ8t
	+oYcf0Rb2E68CbFl/z3N5yVfYiDhGKOuGJ7eclgv8d8fTrPPAZA8FYy8
X-Gm-Gg: AZFdTZd4l8eifvLVNwLtDimaEtEnMn9+vOlMhpkA++15dfB6ycSx3HuSoWIvkkmN3ka
	krxJu9DmYMTBeZQBGpw2hxgQpjEd8kfs7TwZK7kNJp76Nc/tOCMgevPxCJHMNjevEChcod82gna
	HdvsgIyDZwBEyHhRxTV5dOUOFp2j/1s18n0hqZgVM+its+2sxOluP5eVQ2rm796D9h0H8NBWB75
	izS/D5r2+wjBh45UJ/HPu3yEo4dW+dd9DckR1zRp2a7x11z6nVBlewW7ChXnsNz4VLuQlqqFFk+
	4CkZ+0jEkbKrPd1ts6b5qldBRISRRmZH1R/8JuhkCjg6G5HicjNPN3r+66LsNvCjU9kA7jsE9TK
	S+GzMLT0sI+L5impeN/+SvAFfGfqTHe0+K08jtdViEq9qyME68WCiHRTirZRraH1SMpnrfojgNN
	HSWrxtJncKy6Ik54/HJhs5OxY8xikJDOnVcAJkPBvu8LiJpZ3QqcQNNRV19UesFK3g/1l29Ec/J
	wY2gLhg4BzE7A0b3fNwDu0cKBgmUK66jRsx895xOWIPnO7idl/cb65G2otoOx7uyk83/yzJ9L2d
	alPTp9Md+V2tehNayJO4ILBBPoWggPhe6zfM7GLdgFRXIFkr7tw2krYu2NYwTJEyuNMdP1qifw1
	nVJCQJnpiGr6MYoPNS+2ucD/s
X-Received: by 2002:a05:600c:c4a7:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd936d1796mr8378385e9.28.1797375643299;
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 1/7] clk: meson: t7: keep the memory controller APB clock running
Date: Tue, 15 Dec 2026 23:00:31 +0000
Message-ID: <20261215230037.460215-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

The secure firmware accesses the memory controller registers through
this clock, for example when it opens a DMA window for PCIe.

No Linux driver claims the clock, so it is switched off at the end of
boot. The next firmware call that touches the memory controller then
hangs the whole board.

Make the gate read-only, as the S7 driver already does.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..eccda4e188f8 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -934,6 +934,9 @@ static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 #define T7_SYS_PCLK(_name, _reg, _bit, _flags) \
 	MESON_PCLK(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, _flags)
 
+#define T7_SYS_PCLK_RO(_name, _reg, _bit) \
+	MESON_PCLK_RO(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, 0)
+
 static T7_SYS_PCLK(sys_ddr,		SYS_CLK_EN0_REG0, 0,	0);
 static T7_SYS_PCLK(sys_dos,		SYS_CLK_EN0_REG0, 1,	0);
 static T7_SYS_PCLK(sys_mipi_dsi_a,	SYS_CLK_EN0_REG0, 2,	0);
@@ -995,7 +998,7 @@ static T7_SYS_PCLK(sys_i2c_m_f,		SYS_CLK_EN0_REG2, 3,	0);
 static T7_SYS_PCLK(sys_hdmitx_apb,	SYS_CLK_EN0_REG2, 4,	0);
 static T7_SYS_PCLK(sys_i2c_s_a,		SYS_CLK_EN0_REG2, 5,	0);
 static T7_SYS_PCLK(sys_hdmirx_pclk,	SYS_CLK_EN0_REG2, 8,	0);
-static T7_SYS_PCLK(sys_mmc_apb,		SYS_CLK_EN0_REG2, 11,	0);
+static T7_SYS_PCLK_RO(sys_mmc_apb,	SYS_CLK_EN0_REG2, 11);
 static T7_SYS_PCLK(sys_mipi_isp_pclk,	SYS_CLK_EN0_REG2, 17,	0);
 static T7_SYS_PCLK(sys_rsa,		SYS_CLK_EN0_REG2, 18,	0);
 static T7_SYS_PCLK(sys_pclk_sys_apb,	SYS_CLK_EN0_REG2, 19,	0);
-- 
2.56.1

