Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758207;
	b=1YZGyohWJyNCaKTy2y1NwtvBjJHnPItQ2KfORsH4Sn9My6bStnHgrLCHWYNuBihNrHZG
	 hSFNpMIYVeOMYl5rhj0LvPM32x+ygvhVBbUm+Shfxv1h7t2Lp5fKfn0GhovgpQ9qmIU3R
	 ycG8xj83bk/VszfIc6XeR9opwC7WaFoRmtLAW+JxjHC5iC0Q8LuFcVHXd86mHbrIMG46S
	 D7AFwWePsAVDlukxhTfudZBACkLwTC+/+BHqdxNi3XWYej4xiUuJCUApj9wT5oLSSM8gf
	 8bVJeRTiOyk/eL+dLDIWHYVNeaNV5vgY1iniY2OggpDJHr5XsVKTP0kl5z5Ad5YNoAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sVEoVCtB8zTPixnqalJhNIroO98Y58wNtw/u2jwtlCc=;
	b=QD3iIkevL1/A7fLSXxggq8scEiyg5nfE/8jMBdIH7WCrgBuGLnNATE/818GwQtVWqS5G
	 yLTkYzskEMQcsVMw8vStFz/DA87eN3rbnbVTqPzY8Wn+WxB92UFgrqoiW+uW0yt39BGpS
	 eQqra3rLqiVGExvubJihDIN2r3+biTKJ28IIY0KDUhpXgLLa9ILttt7pyBpvsNY1A54aw
	 E1Xz/290Bp2s+nWe3ab9eQqCOv7lLFsxHnPHsEAzJhjIpSAQwHfinFvQn2Ii+wNrpGoIY
	 Dsaf/ZIe88TGT+nSAiDoiH/qkP/VuXYFjXNU6QwY5OT4XIjQKshr4NSYHvIiRHD6LJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLePyTvq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSSp74zq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24A1606A6B6
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24A1606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLePyTvq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSSp74zq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqR3T1005287
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 19:30:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sVEoVCtB8zTPixnqalJhNIroO98Y58wNtw/u2jwtlCc=; b=jLePyTvqBVQahETX
	14/YIyPnkmPNSPTSZYP2mu7aZIi+GsBAIt+8MiiYB9K3H9n/bPV8s0DTBJtgKchj
	Mv9MEWyczbQ58W/AgPr8fuR7fkN56rHtrFGMITGsqaVwjVtPv+rEC0RUNxqaOgPk
	Utw1hTQzrGDbDUOj7eCcPmdjYnHxUgzlHEYg8qfmMRG2eOi2KncBwKUJeg2ujJuf
	53/pv4LoPkWsyYoIQ3qG/7Bg9uAxCtWC1Hy3t38zmiNhB+94R+CJKXnBoS1LSgLV
	V6NOVLwVYDJEqUc5bzfjtaZFWrQ5/PTTbXqnueTxeZpVCiFTOjIORrGxuAYQVxzb
	bgcmBA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekav9ghu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 19:30:05 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99082f450bfso58879241.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758205; x=1797363005; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVEoVCtB8zTPixnqalJhNIroO98Y58wNtw/u2jwtlCc=;
        b=iSSp74zqAN3G1XoDJsMLDcHYsqDgcvQEFDHU802bOLIc+wrxQVzEy2BCgdGAJjdJgi
         Rl4Tn4McJnOp7JQNRAR7mFcfcnXOgDpeUYX9JI2JwmDxnKY3SmIHBPK/pv3V5ja2ib+w
         chaxLhTigyxuVAyjPEahag7SJlioGPAKHZqwxwAxTyvKGTeB/bqEvMtKlaVi7vfqklQN
         RsPIIkhmc1bzU08Yyv9IBH1GvjhThP4QVqmyRA2xUN3IUybrvjCiGqJNpKsKnkQgMsqp
         BBiWFnJexP6GPz2pp6xcZvCn3eJWu4aPV2IBu+GjOufqU29RZ1tpokfSRxL3J49cFJ7x
         3FpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758205; x=1797363005;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVEoVCtB8zTPixnqalJhNIroO98Y58wNtw/u2jwtlCc=;
        b=Xnwz3ijkWyAVxRwcAKu7z1k0+kp8f/gGj+R+2u/Pq5HDdJn+4O5IZwUp+6TLLnsy0F
         0Mv9MMhxX1uM0vW8xOhGmyZPl8hMMY5VHGDJ8DwEocozC7b0zyv0/BOEeS8v2THuhmvb
         U30kRiS82OOQmR0W+VeS+76cmsF0TpWj08VgYj3/8AL8EKJg6erEyW4qydFUzxLtf3qO
         BnbAO0XfE3+PStrgAy4B+7CUr7cvkuChZUpDyR0D+IgKfcUMsm9X1Ke6CREbo9vZhWJQ
         6+duCkbjGqWtL1VI7MinLY99jmtdx0e6aklZejqOOUJWxEQxdSt0rAX5nRPT615gEDgB
         ob3A==
X-Gm-Message-State: AB4q+uEurmAZQPPq0CKzR/ZP4lOlE+kHKvWFzEWjlEmXM9oJo3nQyLsD
	ZWUSxhAuSV/2Zi7UXSmOy1li+4SMP/fmoVLLon4wCumuuhP0q1OLG5x5NRE5c37UWMuj5MmmwYy
	7H3ubIOgYxNrxTtpn7XHL5SMF7dkdGgDurZZbJ8BflNw0DG3/D6+FiXEP3AhgRmM6
X-Gm-Gg: AZFdTZcrA4OeOalPJkfhCTP2C7N3GdFaqMcr21YN+hAuVB5yZqikED43u6i1X5YYpLI
	rh0v3ySIwteJxSd1J69OBItpoZs5XdmuS4PotWYLSb7AL/scakrpdh9BatR9JT/BUxB6ZnRESiT
	fPqzEBVCn/iQYOl8Y5LV0nra+sbvVBoFKoUMwokwUCTHRzrjdGiwVecJSDlKVmsGbA1797oV+V4
	GwD2TDggfb8EClJwgID4sbovLsG8PXqkoIawN3ImkJKKMXGstOviXCBfXdvXopmdu8JyvxfX3mr
	r6dmVo7ECIao6QuBoVCvzc+3cj8OnNLgPj0TNRJL0pogyOVYDNJxnswzWB7H1ACnW4G0F6DNg0O
	A2Xm5Eqrusu+UGdsiQOX9NrfxsPM1wr9ZdfxcJzjK1d+SEX1izO2bVzBO
X-Received: by 2002:a05:6102:418c:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7db48ae1788mr217011137.1.1796758204305;
        Tue, 08 Dec 2026 11:30:04 -0800 (PST)
X-Received: by 2002:a05:6102:418c:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7db48ae1788mr216967137.1.1796758203526;
        Tue, 08 Dec 2026 11:30:03 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:02 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:48 +0200
Subject: [PATCH v3 2/4] platform: arm64: lenovo-thinkpad-t14s: Add Gen 7 EC
 support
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
Message-Id: <20261208-t14s-gen7-ec-v3-2-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=13449;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=rAQYPVf4gJTI/sKTQ2IA7WTK6/ttW2rM6Xc7F7MXGp0=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqy78ESnG6e/mnPaxjjhfVPxntWHfBK17GJ8
 3G/CEruvhCJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhasgAKCRAbX0TJAJUV
 VmBDD/9/O0zbZyKGi77pZAtOHT2Ll5VfxkmYLBEJqFEgicuaLbS3EEy5dlVdBzMfpJP1bcdPKVc
 pem27Xd+k4VQYk6fbcdYDdIlFjjkw8t03RyZLjwXxcBORelSXckzQgTiakA+4E+jmRB/tszw4g7
 UmFFLV9FygkZJSAGmXMhMdTntkVcTix4BP2yJNrTtWX8HOa5GIL8P0thLODXtYJnFeOJy9XotIy
 GC92UggYik4nmO/EUhnpqLGvAw6S0Fyw+u6uwl6RtaZPT/gEXjekO/zDkPJp5odbbNgUF+spzda
 v/4fddCwK9e/b+4Xtzhr+Izrb1soDsNLO1FuZRvpqZx//dULBhGtoPEMYsH0ZjOzCRH5k9N/+TG
 S2C+9I/1oXC3F0d1Xu2iFXbYdep7xTu2hxTZ8oCa5HWZhKAHjQCrJErIQ9itCGSTuPqwLUttYhH
 2uclw+tp+yJJfS9tgBrcKO8/Vam0MrrgKRtfZktc8Sgk8wJp7GrUwcqlGIICy6sKQXyMXX1RzBy
 VSjd82pOozifu1DJiTX5lAsGcsCRUeEBRFM/GoedOT9MDWlMVxsfSFNIjqO1jjQplFpfDFFg53J
 FItAiqj32lnmJfdj76XBzNck+DUzI5GGFMkVon3dtxc9fH1esOPzNDhPahqlMMotHJKRIRPiOae
 LqIkRn5+moWm6rg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXw5N8WnNqvpyc
 iC78bNJYm/jD8+2ylg7WknerV2xno9Ca6xd6MOHSGlfrMPh7j1ZnPc/bF0vYXx+/XOVCKEgNwjN
 aU3fOReDX1Q2CF7/3GW4Q6tKZdG38SxAJR798iX8VLVxdYyWUwD/7g4hq1vPdzbkPBs4TVNFxto
 8eGfdrb+9SBudtecgvqHHFWeMUyrXbKob9f3YUcfLdLJUbefMI2LHk1z5xIWgA/17HkLF3NHnW2
 5DhB/pEBQZ5+mqczAporF9PcyFWJzzAHB10Ft22Or5rg7glByraYSq1oS8idxnSiuVaDx+EJDi1
 PYuYba8I8tFR1WnI47Dq1Qr4Bm6ZtfhaI1S8LXAVvyALOdhGojGssMKCjsF6F8AQxAhuI/DiOvu
 QKXtnDRT0Jo5U/+rUUAZTUHbSUz5ViUda6kGJCsOXN6Ybt3ff2xc46/v17BmZjogaNs0tZ497Pk
 IPGVMbPuye77e/hC1RA==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b185abd cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=5lBLOO2joJPd8x9K1PgA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: xSNPC_gVpip6bOQt6AOa9ewVW_LgPXN8
X-Proofpoint-ORIG-GUID: xSNPC_gVpip6bOQt6AOa9ewVW_LgPXN8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX22i4ITVozp2s
 Nbkr/uVk5ZJXwQiKBZB2C5vA6mD0dBWN5zLMp2Ws3rphiXvb3gApNoPNujMh/MyHmdy0IEO5V08
 Ji701YDiCHehHPvJ38i6KkDhiCTHfNc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

The embedded controller of the ThinkPad T14s Gen 7 uses the same
register layout and event codes as the Gen 6 one, but a different set
of I2C commands. Going by the ACPI EC accessors in the Gen 7 firmware:

  - register read:  write {0x80, reg}, then write {0x80} + read 1 byte
  - register write: write {0x81, reg, val}
  - event read:     write {0x84, 0x00}, then write {0x84} + read 1 byte

With the Gen 6 commands the EC never reports any event and the LED
and keyboard backlight accesses have no effect.

Describe the bus accessors and event read per variant and add one for
the Gen 7. The multi-message Gen 7 reads are done with the I2C bus
locked, as the Gen 6 ones already are.

Besides the protocol, the Gen 7 differs in a few other places:

  - there is no second keyboard backlight register and, when cycled
    with Fn+Space, the keyboard backlight also reports level 3;
  - the mic mute LED is a generic LED (id 0x0e) instead of a bit in the
    audio register;
  - Fn+F12 reports its own event code (0x19);
  - suspend is signalled through bit 5 of register 0xcf instead of the
    Gen 6 modern standby register, and the firmware makes the power and
    lid logo LEDs glow while suspended;
  - a few hotkeys which already come in through the I2C-HID keyboard
    (volume, mute and some Fn+Fxx combinations) also raise an EC event,
    and the firmware reports some status events nobody acts upon.

Handle those differences and treat the Gen 7 only events as known ones,
ignoring the duplicate hotkey events.

Co-developed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Tested-by: Hans de Goede <johannes.goede@oss.qualcomm.com> # T14s gen 6 and T14s gen 7
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/platform/arm64/lenovo-thinkpad-t14s.c | 197 ++++++++++++++++++++++++--
 1 file changed, 186 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/arm64/lenovo-thinkpad-t14s.c b/drivers/platform/arm64/lenovo-thinkpad-t14s.c
index a291daba0577..8dca04a4e2c6 100644
--- a/drivers/platform/arm64/lenovo-thinkpad-t14s.c
+++ b/drivers/platform/arm64/lenovo-thinkpad-t14s.c
@@ -17,7 +17,9 @@
 #include <linux/interrupt.h>
 #include <linux/leds.h>
 #include <linux/lockdep.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/pm.h>
@@ -26,8 +28,20 @@
 #define T14S_EC_CMD_ECWR	0x03
 #define T14S_EC_CMD_EVT		0xf0
 
+/*
+ * The Gen 7 (Snapdragon X2) EC uses a different command set over I2C, as
+ * described by the ACPI EC accessors in its firmware (RDEC, WREC, QEVT).
+ */
+#define T14S_GEN7_EC_CMD_RD	0x80
+#define T14S_GEN7_EC_CMD_WR	0x81
+#define T14S_GEN7_EC_CMD_EVT	0x84
+#define T14S_GEN7_EC_LED_MIC_MUTE	0x0e
+
 #define T14S_EC_REG_LED				0x0c
 #define T14S_EC_REG_KBD_BL1			0x0d
+#define T14S_EC_REG_MODERN_STANDBY_GEN7		0xcf
+/* Gen 7 DSDT sets this bit on Windows modern standby entry */
+#define T14S_EC_MODERN_STANDBY_GEN7_ESLS	BIT(5)
 #define T14S_EC_REG_MODERN_STANDBY		0xe0
 #define T14S_EC_MODERN_STANDBY_ENTRY		BIT(1)
 #define T14S_EC_MODERN_STANDBY_EXIT		BIT(0)
@@ -41,6 +55,7 @@
 #define T14S_EC_EVT_NONE			0x00
 #define T14S_EC_EVT_KEY_FN_4			0x13
 #define T14S_EC_EVT_KEY_FN_F7			0x16
+#define T14S_EC_EVT_KEY_FN_F12_GEN7		0x19
 #define T14S_EC_EVT_KEY_FN_SPACE		0x1f
 #define T14S_EC_EVT_KEY_TP_DOUBLE_TAP		0x20
 #define T14S_EC_EVT_AC_CONNECTED		0x26
@@ -67,6 +82,18 @@
 #define T14S_EC_EVT_KEY_FN_F11			0x7a
 #define T14S_EC_EVT_KEY_FN_G			0x7e
 
+/* Gen 7 only */
+#define T14S_GEN7_EC_EVT_HKEY_1010		0x14
+#define T14S_GEN7_EC_EVT_HKEY_1011		0x15
+#define T14S_GEN7_EC_EVT_HKEY_1017		0x1c
+#define T14S_GEN7_EC_EVT_STATUS_35		0x35
+#define T14S_GEN7_EC_EVT_DYTC			0x3c
+#define T14S_GEN7_EC_EVT_STATUS_40		0x40
+#define T14S_GEN7_EC_EVT_STATUS_4B		0x4b
+#define T14S_GEN7_EC_EVT_STATUS_4E		0x4e
+#define T14S_GEN7_EC_EVT_HKEY_1016		0x76
+#define T14S_GEN7_EC_EVT_HKEY_1015		0x7b
+
 /* Hardware LED blink rate is 1 Hz (500ms off, 500ms on) */
 #define T14S_EC_BLINK_RATE_ON_OFF_MS		500
 
@@ -83,6 +110,7 @@
 enum t14s_ec_led_status_t {
 	T14S_EC_LED_OFF =	0x00,
 	T14S_EC_LED_ON =	0x80,
+	T14S_EC_LED_GLOW =	0xa0, /* Gen 7 only, only works for power and lid LEDs */
 	T14S_EC_LED_BLINK =	0xc0,
 };
 
@@ -93,9 +121,18 @@ struct t14s_ec_led_classdev {
 	struct t14s_ec *ec;
 };
 
+struct t14s_ec;
+
+struct t14s_ec_variant {
+	const struct regmap_bus *regmap_bus;
+	int (*read_evt)(struct t14s_ec *ec, u8 *val);
+};
+
 struct t14s_ec {
 	struct regmap *regmap;
 	struct device *dev;
+	const struct t14s_ec_variant *variant;
+	enum led_brightness mic_mute_cache;
 	struct t14s_ec_led_classdev led_pwr_btn;
 	struct t14s_ec_led_classdev led_chrg_orange;
 	struct t14s_ec_led_classdev led_chrg_white;
@@ -206,6 +243,85 @@ static int t14s_ec_read_evt(struct t14s_ec *ec, u8 *val)
 	return ret;
 }
 
+static int t14s_gen7_ec_cmd_read(struct t14s_ec *ec, u8 cmd, u8 arg, u8 *val)
+{
+	struct i2c_client *client = to_i2c_client(ec->dev);
+	u8 req[2] = { cmd, arg };
+	struct i2c_msg msgs[2] = {
+		{ .addr = client->addr, .flags = 0, .len = 2, .buf = &req[0] },
+		{ .addr = client->addr, .flags = I2C_M_RD, .len = 1, .buf = val },
+	};
+	int ret;
+
+	i2c_lock_bus(client->adapter, I2C_LOCK_SEGMENT);
+
+	/* Send cmd + arg */
+	ret = __i2c_transfer(client->adapter, msgs, 1);
+	if (ret < 0)
+		goto out;
+
+	/* Resend the cmd byte + read the value */
+	msgs[0].len = 1;
+	ret = __i2c_transfer(client->adapter, msgs, 2);
+	if (ret < 0)
+		goto out;
+
+	ret = ret == 2 ? 0 : -EIO;
+out:
+	i2c_unlock_bus(client->adapter, I2C_LOCK_SEGMENT);
+	return ret;
+}
+
+static int t14s_gen7_ec_write(void *context, unsigned int reg,
+			      unsigned int val)
+{
+	struct t14s_ec *ec = context;
+	struct i2c_client *client = to_i2c_client(ec->dev);
+	u8 buf[3] = { T14S_GEN7_EC_CMD_WR, reg, val };
+	int ret;
+
+	ret = i2c_master_send(client, buf, sizeof(buf));
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int t14s_gen7_ec_read(void *context, unsigned int reg,
+			     unsigned int *val)
+{
+	struct t14s_ec *ec = context;
+	u8 result;
+	int ret;
+
+	ret = t14s_gen7_ec_cmd_read(ec, T14S_GEN7_EC_CMD_RD, reg, &result);
+	if (ret)
+		return ret;
+
+	*val = result;
+	return 0;
+}
+
+static const struct regmap_bus t14s_gen7_ec_regmap_bus = {
+	.reg_write = t14s_gen7_ec_write,
+	.reg_read = t14s_gen7_ec_read,
+};
+
+static int t14s_gen7_ec_read_evt(struct t14s_ec *ec, u8 *val)
+{
+	return t14s_gen7_ec_cmd_read(ec, T14S_GEN7_EC_CMD_EVT, 0x00, val);
+}
+
+static const struct t14s_ec_variant t14s_ec_variant = {
+	.regmap_bus = &t14s_ec_regmap_bus,
+	.read_evt = t14s_ec_read_evt,
+};
+
+static const struct t14s_ec_variant t14s_gen7_ec_variant = {
+	.regmap_bus = &t14s_gen7_ec_regmap_bus,
+	.read_evt = t14s_gen7_ec_read_evt,
+};
+
 static void t14s_ec_write_sequence(struct t14s_ec *ec, u8 reg, u8 val, u8 cnt)
 {
 	int i;
@@ -318,6 +434,9 @@ static int t14s_kbd_bl_set(struct led_classdev *led_cdev,
 	if (ret < 0)
 		return ret;
 
+	if (ec->variant == &t14s_gen7_ec_variant)
+		return 0;
+
 	val = FIELD_PREP(T14S_EC_KBD_BL2_MASK, brightness);
 	ret = regmap_update_bits(ec->regmap, T14S_EC_REG_KBD_BL2,
 				 T14S_EC_KBD_BL2_MASK, val);
@@ -338,7 +457,11 @@ static enum led_brightness t14s_kbd_bl_get(struct led_classdev *led_cdev)
 	if (ret < 0)
 		return ret;
 
-	return FIELD_GET(T14S_EC_KBD_BL1_MASK, val);
+	/*
+	 * When cycled with Fn+Space, the Gen 7 EC also uses 3 for the high
+	 * level, which looks the same as 2.
+	 */
+	return min(FIELD_GET(T14S_EC_KBD_BL1_MASK, val), 2);
 }
 
 static void t14s_kbd_bl_update(struct t14s_ec *ec)
@@ -383,7 +506,10 @@ static enum led_brightness t14s_mic_mute_led_get(struct led_classdev *led_cdev)
 	struct t14s_ec *ec = container_of(led_cdev, struct t14s_ec,
 					  led_mic_mute);
 
-	return t14s_audio_led_get(ec, T14S_EC_MIC_MUTE_LED);
+	if (ec->variant == &t14s_ec_variant)
+		return t14s_audio_led_get(ec, T14S_EC_MIC_MUTE_LED);
+
+	return ec->mic_mute_cache;
 }
 
 static int t14s_mic_mute_led_set(struct led_classdev *led_cdev,
@@ -391,8 +517,19 @@ static int t14s_mic_mute_led_set(struct led_classdev *led_cdev,
 {
 	struct t14s_ec *ec = container_of(led_cdev, struct t14s_ec,
 					  led_mic_mute);
+	int ret;
 
-	return t14s_audio_led_set(ec, T14S_EC_MIC_MUTE_LED, brightness);
+	if (ec->variant == &t14s_ec_variant)
+		return t14s_audio_led_set(ec, T14S_EC_MIC_MUTE_LED, brightness);
+
+	ret = regmap_write(ec->regmap, T14S_EC_REG_LED,
+			   T14S_GEN7_EC_LED_MIC_MUTE |
+			   (brightness ? T14S_EC_LED_ON : T14S_EC_LED_OFF));
+	if (ret < 0)
+		return ret;
+
+	ec->mic_mute_cache = brightness ? LED_ON : LED_OFF;
+	return 0;
 }
 
 static enum led_brightness t14s_spk_mute_led_get(struct led_classdev *led_cdev)
@@ -444,6 +581,7 @@ static const struct key_entry t14s_keymap[] = {
 	T14S_EC_KEY_ENTRY(FN_F10, KEY_SELECTIVE_SCREENSHOT),
 	T14S_EC_KEY_ENTRY(FN_F11, KEY_LINK_PHONE),
 	T14S_EC_KEY_ENTRY(FN_F12, KEY_BOOKMARKS),
+	T14S_EC_KEY_ENTRY(FN_F12_GEN7, KEY_BOOKMARKS),
 	T14S_EC_KEY_ENTRY(FN_SPACE, KEY_KBDILLUMTOGGLE),
 	T14S_EC_KEY_ENTRY(FN_ESC, KEY_FN_ESC),
 	T14S_EC_KEY_ENTRY(FN_TAB, KEY_ZOOM),
@@ -478,7 +616,7 @@ static irqreturn_t t14s_ec_irq_handler(int irq, void *data)
 	int ret;
 	u8 val;
 
-	ret = t14s_ec_read_evt(ec, &val);
+	ret = ec->variant->read_evt(ec, &val);
 	if (ret < 0) {
 		dev_err(ec->dev, "Failed to read event\n");
 		return IRQ_HANDLED;
@@ -501,6 +639,7 @@ static irqreturn_t t14s_ec_irq_handler(int irq, void *data)
 	case T14S_EC_EVT_KEY_FN_4:
 	case T14S_EC_EVT_KEY_FN_F8:
 	case T14S_EC_EVT_KEY_FN_F12:
+	case T14S_EC_EVT_KEY_FN_F12_GEN7:
 	case T14S_EC_EVT_KEY_FN_TAB:
 	case T14S_EC_EVT_KEY_FN_F10:
 	case T14S_EC_EVT_KEY_FN_N:
@@ -553,6 +692,23 @@ static irqreturn_t t14s_ec_irq_handler(int irq, void *data)
 	case T14S_EC_EVT_KEY_FN_D:
 		dev_dbg(ec->dev, "FN + D - toggle privacy guard mode\n");
 		break;
+	case T14S_GEN7_EC_EVT_DYTC:
+	/*
+	 * Keys which send an EC event which the DSDT maps to a HKEY, which
+	 * also send a key-press over I2C-HID, so ignore the EC event.
+	 */
+	case T14S_GEN7_EC_EVT_HKEY_1010:
+	case T14S_GEN7_EC_EVT_HKEY_1011:
+	case T14S_GEN7_EC_EVT_HKEY_1015:
+	case T14S_GEN7_EC_EVT_HKEY_1016:
+	case T14S_GEN7_EC_EVT_HKEY_1017:
+	/* Status events the Gen 7 firmware does not act upon either */
+	case T14S_GEN7_EC_EVT_STATUS_35:
+	case T14S_GEN7_EC_EVT_STATUS_40:
+	case T14S_GEN7_EC_EVT_STATUS_4B:
+	case T14S_GEN7_EC_EVT_STATUS_4E:
+		dev_dbg(ec->dev, "EC event 0x%02x\n", val);
+		break;
 	default:
 		dev_info(ec->dev, "Unknown EC event: 0x%02x\n", val);
 		break;
@@ -572,9 +728,13 @@ static int t14s_ec_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	ec->dev = dev;
+	ec->variant = i2c_get_match_data(client);
+	if (!ec->variant)
+		ec->variant = &t14s_ec_variant;
+
 	i2c_set_clientdata(client, ec);
 
-	ec->regmap = devm_regmap_init(dev, &t14s_ec_regmap_bus,
+	ec->regmap = devm_regmap_init(dev, ec->variant->regmap_bus,
 				      ec, &t14s_ec_regmap_config);
 	if (IS_ERR(ec->regmap))
 		return dev_err_probe(dev, PTR_ERR(ec->regmap),
@@ -624,8 +784,15 @@ static int t14s_ec_suspend(struct device *dev)
 
 	led_classdev_suspend(&ec->kbd_backlight);
 
-	t14s_ec_write_sequence(ec, T14S_EC_REG_MODERN_STANDBY,
-			       T14S_EC_MODERN_STANDBY_ENTRY, 3);
+	if (ec->variant == &t14s_ec_variant) {
+		t14s_ec_write_sequence(ec, T14S_EC_REG_MODERN_STANDBY,
+				       T14S_EC_MODERN_STANDBY_ENTRY, 3);
+	} else {
+		regmap_assign_bits(ec->regmap, T14S_EC_REG_MODERN_STANDBY_GEN7,
+				   T14S_EC_MODERN_STANDBY_GEN7_ESLS, 1);
+		t14s_led_set_status(ec, &ec->led_pwr_btn, T14S_EC_LED_GLOW);
+		t14s_led_set_status(ec, &ec->led_lid_logo_dot, T14S_EC_LED_GLOW);
+	}
 
 	return 0;
 }
@@ -634,8 +801,15 @@ static int t14s_ec_resume(struct device *dev)
 {
 	struct t14s_ec *ec = dev_get_drvdata(dev);
 
-	t14s_ec_write_sequence(ec, T14S_EC_REG_MODERN_STANDBY,
-			       T14S_EC_MODERN_STANDBY_EXIT, 3);
+	if (ec->variant == &t14s_ec_variant) {
+		t14s_ec_write_sequence(ec, T14S_EC_REG_MODERN_STANDBY,
+				       T14S_EC_MODERN_STANDBY_EXIT, 3);
+	} else {
+		regmap_assign_bits(ec->regmap, T14S_EC_REG_MODERN_STANDBY_GEN7,
+				   T14S_EC_MODERN_STANDBY_GEN7_ESLS, 0);
+		t14s_led_set_status(ec, &ec->led_pwr_btn, T14S_EC_LED_ON);
+		t14s_led_set_status(ec, &ec->led_lid_logo_dot, T14S_EC_LED_ON);
+	}
 
 	led_classdev_resume(&ec->kbd_backlight);
 
@@ -645,13 +819,14 @@ static int t14s_ec_resume(struct device *dev)
 }
 
 static const struct of_device_id t14s_ec_of_match[] = {
-	{ .compatible = "lenovo,thinkpad-t14s-ec" },
+	{ .compatible = "lenovo,thinkpad-t14s-ec", .data = &t14s_ec_variant },
+	{ .compatible = "lenovo,thinkpad-t14s-gen7-ec", .data = &t14s_gen7_ec_variant },
 	{}
 };
 MODULE_DEVICE_TABLE(of, t14s_ec_of_match);
 
 static const struct i2c_device_id t14s_ec_i2c_id_table[] = {
-	{ .name = "thinkpad-t14s-ec" },
+	{ .name = "thinkpad-t14s-ec", .driver_data = (kernel_ulong_t)&t14s_ec_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, t14s_ec_i2c_id_table);

-- 
2.54.0

