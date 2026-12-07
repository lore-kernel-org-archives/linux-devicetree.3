Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662566;
	b=igD69cYxQJwmfND8CGL2PqAZeM7U5XfHVrGrWWqkz6Xfwhdx1ZYggHSBtV9+QvA6HeLc
	 fhjjNYJ746cSDK0EOgqeP7cVHTZ0+VVtHVlwUyWvAH8T3UK/2qKBuRJKXhLBrxwOXQNi0
	 ndWyKMjw2AlPc+7ww69ETGHPrHLMVv+q0BGFoSrayAZNIyC+1aWWBDC5aBM3hjBW6UgPo
	 SYx2YovGG/X5D+X4tl7tQVvDaRf5TPN28W3S1A8K45bQ561V3T/c0gA2yiHbCul4NaXg4
	 yrLJtctbWnFkOlmultcqRw3cOdWLSjGpi2tmeUXYSfgA0bNJUTDEwb+FzF/k8czHZjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
	b=G5MnWFvwI7mhz+cg3YYbrI6NvFwCzD3E27Bk3gOhbwqXT0BmLCzJYK+Ae4hAzfbETKp8
	 xmS2y7vTcTtmCTJUOKr4EdVFV7PYAztk88Eui39wvp4Z2GLm5LkBqa/YmmvwrSZlmKUhX
	 CPwgevJ6s7K5U7xnM8YlZgDIE6OYaGHGHWLArs1UsKbkNsBTBBctwAbMpOwGH1M4mGb1o
	 ODhtDTwDTqezouoFU6al4u3NhoxzEUPj7ofj01hh93cI+me9p6WxCVSHYUSccByjbiUP1
	 YRm+tEK3rjjWv9Q0sN3QLl50XkpM0tUVXUDSwstqG7gYaeW+c9OF5g0MsSXtH2mroCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyRpvwNb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C4F606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C4F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyRpvwNb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so1998886f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662564; x=1797267364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=OyRpvwNbkrUD4gmrIKGDXexhbLjIU5BYyWxvivQdsYOBNtrc9wHNJwVEVL3yx6Ws3J
         bDk6uEd3Esap3DMf82MP9ugGsbgoM+Vak8S9D7tAMb337w8Ffengh+ynppFOMfBY97VC
         XI3Z9b/zVA7FqL+dvuzSnH/qfsGB8vyYiCvQAhoF2NzvyDyFXeOiKDdAXhycz3ioGV/T
         jI0TaomnOMPLv+8OVwT/CZk/60QkoQDs9ejqKft3cli6Tn/uRDd58/RRPt8eUvx97jEX
         YiQ2q/zRbC9L8LN5Jd0T78dhbRGxQZx5x/ymG5IcmEvkB2XoMffULK6hULgOWNtaEwRL
         iA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662564; x=1797267364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=JOxeiVY+ev2KKSrJNCSJ1NykcwswE9u7t0pPtsd4D1liV8i9DfxExRsW41l9HxFjdW
         +9Nq+DG7UeRGlaovAtN1xn1dxaMkcGk2Qd8G5on8y3KaMP/zg4XXAOy/5vEIXYjXgI69
         ZPIN7RF8ft94Y+vAWT/ImRh5Rd8X2AOX9H3D8UNRMSgBXMhCrSyO9xLrReJ0leVd+tTM
         +/auzjZIwcFbKcrmWgKpQzxJEk1GoC0pEnfeAlNFfy88nG56QGUmNGrE32ktmHFHarOv
         skAsq2cqqFcz+VJFX321O3yagJZ9+PLRe4HRfqX1X2JsJA/1N+AFLloLHdlOJxT6UGmv
         4zgg==
X-Forwarded-Encrypted: i=1; AL+hErHdj9JgQUdJKxWfwdsDaAmlYOaqy0vDl5jtyGoUemFQTDph1Fi0IsNwE5DvWGydeuheLuksYkz3YS5P@vger.kernel.org
X-Gm-Message-State: AB4q+uHNXIhVYqOTIc2D/cwM7uDEtRMyL0GFQBfr5nf+tHkE1lJJWMGV
	1MUiCTAQjKLHHfamRJiUG3YdUqPT0qFYqshUxLibQHIal+zWuYURP4F3djXaO8r/
X-Gm-Gg: AZFdTZfx4v6hMjo+myvy22T5k6MK1vKYBE6wfeMxFJKVPtdUwSczJtOHr/4VpcMYW4w
	bsF5H1/oMlLeWEmzqwDHWK1B1L1IOAWh9QHxBqS83M9BRKGpefgfAqP/o1qInHz4Pprcvvomzaw
	H2d6FOJCX0j7ExS+LHt6e/dhTcu+zP8F+KzhG1/kT5E1eAm628kzQTfYWMbBsXKdWJZK4fLl4Dq
	EUvmBtKNHnUCE4g8/EV5/C1YjBEoQA+SC483L3ea0g8Z05v9C1cqXCO/9K3w7EXb4L4WB+M8wM0
	CXv8njo1Yc++gmTTFNbSoypp3gWQh4Oi7Ziri/ABdG4HrC1wtdbC4PO2PUDMIAYG559ALUSsyLs
	JUO8N6BhJ9p8aefu3D8gTxeZJUEzsPkrclUJvQZrlqckdRN4bCQRyNDzioxppANtC8X16JtNRbT
	adnS9+iCV11TReXaYfI4YTKAmgSsHyd/Nyg0U/72k+KAj25AVlUmnE+iBKU6rChBfkbm771/K8y
	2lFK3aXfrXXBvQhYSM1mjgODI89hfE5kXbkf6sTI5K7pjEznS2kif5C2gVttuTWkFLseR7ydR/O
	xa/yjDyElzlgM/azrrlGkJiVQ7Unc0vZOSYbqnNgGlKbsrxWiQtD3DvxpUnJnnv60RQCSIRL
X-Received: by 2002:a05:6000:2997:20b0:49d:1ce3:1849 with SMTP id ffacd0b85a97d-4d1e974e4c6mr16105017f8f.21.1796662564199;
        Mon, 07 Dec 2026 08:56:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:50 +0300
Subject: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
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
Message-Id: <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

The MT6895 topckgen has muxes whose gate is voted through the hardware
voter, like on MT8196, but no FENC status to tell when the clock is
actually running.

Add mtk_mux_gate_hwv_clr_set_upd_ops for them. Enabling waits for DONE
and then for the pdn bit in the mux register to clear, which is the
real state of the gate, like the CON0 enable bit for the HWV PLLs; on
MT6895 it clears within 0.5 us of the write, and DONE is back after
about 2 us. Disabling is the same as for the FENC muxes.

Unlike the HWV PLL ops, enable does not poll the SET readback first:
the pdn bit is the real state and is checked last anyway. If another
master already keeps the mux running, pdn is already clear and enable
returns once DONE is set, before this vote may have been processed; no
register tells when it has been, and the vendor driver, which does poll
the readback, returns at the same point.

Unlike for the HWV PLLs, enable does not wait for the previous
transaction: on MT6895 a second vote written about 1 us into a running
one, for the same bit, another mux in the same register or another
register, always ended up in the requested state.

The new macro does not set CLK_SET_RATE_PARENT by default, like the
FENC variant: these muxes are fed from dividers of PLLs shared with the
rest of the SoC.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 35 +++++++++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mux.h | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..5e322af4c000 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -20,6 +20,7 @@
 #include "clk-mux.h"
 
 #define MTK_WAIT_FENC_DONE_US	30
+#define MTK_WAIT_PDN_DONE_US	30
 
 struct mtk_clk_mux {
 	struct clk_hw hw;
@@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_hw *hw)
 	return ret;
 }
 
+static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
+{
+	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
+	u32 val;
+	int ret;
+
+	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
+		     BIT(mux->data->gate_shift));
+
+	ret = regmap_read_poll_timeout_atomic(mux->regmap_hwv,
+					      mux->data->hwv_sta_ofs, val,
+					      val & BIT(mux->data->gate_shift),
+					      0, MTK_WAIT_HWV_DONE_US);
+	if (ret)
+		return ret;
+
+	return regmap_read_poll_timeout_atomic(mux->regmap,
+					       mux->data->mux_ofs, val,
+					       !(val & BIT(mux->data->gate_shift)),
+					       1, MTK_WAIT_PDN_DONE_US);
+}
+
 static void mtk_clk_mux_hwv_disable(struct clk_hw *hw)
 {
 	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
@@ -230,6 +253,8 @@ static bool mtk_clk_mux_uses_hwv(const struct clk_ops *ops)
 {
 	if (ops == &mtk_mux_gate_hwv_fenc_clr_set_upd_ops)
 		return true;
+	if (ops == &mtk_mux_gate_hwv_clr_set_upd_ops)
+		return true;
 
 	return false;
 }
@@ -271,6 +296,16 @@ const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops = {
 };
 EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_fenc_clr_set_upd_ops);
 
+const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops = {
+	.enable = mtk_clk_mux_hwv_enable,
+	.disable = mtk_clk_mux_hwv_disable,
+	.is_enabled = mtk_clk_mux_is_enabled,
+	.get_parent = mtk_clk_mux_get_parent,
+	.set_parent = mtk_clk_mux_set_parent_setclr_lock,
+	.determine_rate = mtk_clk_mux_determine_rate,
+};
+EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_clr_set_upd_ops);
+
 static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 					   const struct mtk_mux *mux,
 					   struct regmap *regmap,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..53f5fdb2ae47 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -85,6 +85,7 @@ extern const struct clk_ops mtk_mux_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_fenc_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
+extern const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops;
 
 #define MUX_GATE_CLR_SET_UPD_FLAGS(_id, _name, _parents, _mux_ofs,	\
 			_mux_set_ofs, _mux_clr_ofs, _shift, _width,	\
@@ -168,6 +169,39 @@ extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
 				_shift, _width, _gate, _upd_ofs, _upd,			\
 				_fenc_sta_mon_ofs, _fenc, 0)
 
+#define MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,				\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd,			\
+				_flags) {						\
+			.id = _id,							\
+			.name = _name,							\
+			.mux_ofs = _mux_ofs,						\
+			.set_ofs = _mux_set_ofs,					\
+			.clr_ofs = _mux_clr_ofs,					\
+			.hwv_sta_ofs = _hwv_sta_ofs,					\
+			.hwv_set_ofs = _hwv_set_ofs,					\
+			.hwv_clr_ofs = _hwv_clr_ofs,					\
+			.upd_ofs = _upd_ofs,						\
+			.mux_shift = _shift,						\
+			.mux_width = _width,						\
+			.gate_shift = _gate,						\
+			.upd_shift = _upd,						\
+			.parent_names = _parents,					\
+			.num_parents = ARRAY_SIZE(_parents),				\
+			.flags =  _flags,						\
+			.ops = &mtk_mux_gate_hwv_clr_set_upd_ops,			\
+		}
+
+#define MUX_GATE_HWV_CLR_SET_UPD(_id, _name, _parents,					\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd)			\
+			MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,		\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd, 0)
+
 #define MUX_GATE_FENC_CLR_SET_UPD_FLAGS(_id, _name, _parents, _paridx,		\
 			_num_parents, _mux_ofs, _mux_set_ofs, _mux_clr_ofs,	\
 			_shift, _width, _gate, _upd_ofs, _upd,			\

-- 
2.56.1

