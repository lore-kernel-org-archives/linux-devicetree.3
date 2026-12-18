Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574197;
	b=q/rvbLm5XMEFKeFeHXb9DLAvpPSrDak9nhvmPv9IKRWO1Gwybcv+scaiTeakcxPCVAR1
	 0RrVGarALwtiPhKIpjj4yMepNMoaGnQ/w9VeORapW6XZmLWOsfaRzIjBKjSOPSh5splZS
	 nXkk+U0AEwUR3Ys7MrEAYB4o/w54EeDAgR69SUklFSUFRFZusXIeTN9LbdOqu+j1EnSp1
	 n24lz7YVYTQrMkrfkOW3dpNk46wys0VNxYCNZOTjoV3NOds7wgeMNLAtRm9H8PFwOoAfa
	 Pj0xH8U0J/tPzC0HaIR/q0lIS/5wNuJlRE2PcdtVyDTJw0kDG90l51vFU0cK4KzC3Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=;
	b=2HQ5jbvy2U+3RzHHS4yJ2gTTb7JJW/lyDfz3s7MEupMc+vVE4rSD490V9PGfzDqkFwPI
	 0vfnUeRPL5M0lMG30jmnXCdFEgBQ1yRBoUISEWIMG895+r8FjQpZYKwB5MiD4hUNFOcKW
	 wq2Nem6av7TsDoEI3kQa4P+TSIKR64KrnCSH4WaczM+inZjbolpWGnqZ+S3VQ8dG1hzcR
	 JdBKJlty4iqhbETBasZrKM8b5+79uGQ33D9/kGspAO1R/dGkAi69w07u94v/lwm5f0xCF
	 3x7G49Wdoci632dQ92cdeXqmfZOtX3ouMGJakQoAFzIZz/Toa8YrbGan96Oo7ILzkCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BSMbe4+1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRzE+W8L;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A305A606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A305A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BSMbe4+1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRzE+W8L
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b6SB391926
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=; b=BSMbe4+14COKQaWL
	KSEsPz08DJIQdolXj5eo7J5IVXjkLSdLuSmQo3nE6Vwcg+xuuHYYeWYCM7tjP6ij
	uFIt8qLzMJ8IMOPW1w+QiGeqmX1SHmYkW+cut7e5nzd4BlvI4DoXqtInPXP5aS+k
	vsAuuN2y0qb2bofBCvcWM360hnIsPL+PPtqg5B5xapyTYQ2pPHCYOvWFmvv2xJQo
	zxhebFwMS+DQg321O5MEEmsGwXo0qkT/Jtk/+P9R2syEDmgVSTrgHC9uYf5iWpo6
	N7iFaAS8e/Vs+5TOt3ltSjm5GYavZwvc/eiAs6Nsx1u25MECVIoVcR+lbe6hwJva
	Yfhxgg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5ht4uw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso403767885a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574195; x=1798178995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=;
        b=BRzE+W8LF7hCBgVa8WvGiyQ3GmINL+QiH6XXlhWXwnT7jvuVH9VSQRrxhw1PRNV2qE
         EyEfGevmqT/rwhJnmIxpv+nQ0wwhW4wcGA0nSu05d9a2r2nJra6utbSx4SjghGZypKvV
         ERzOlR2Ic1tIXDtxzVJRvxbDnzZHI72P6SqqIAsisHYiIsc1pfjXuD8MDOAvXugRKRMH
         NGTEwtC0d4+9izOP/g4Ow6TusPNYuX1GrmZAKCEhd2qvHAGqxQgbvZFR3gWGmydF9XaI
         ekMTP9lcBUZp+k1TFHZHiXE/x9DBjvMqPf4v1FSe1xKQWbUG7ME844DUanFhdASt39+n
         fECQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574195; x=1798178995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=;
        b=fGKi6GHEOcIkb3f5fp+30SxWfpW0zuaEn7O3k6xdBmQ/FTCCGn6yjMfd8HMZBvjDyF
         3gt8AK5OiRR2FFVVsN9gNKIJtCn7IEOL3prxUDnoDmuIj7ckdD/Dqrth23qDBLY3KAFz
         dbbn27GGm7TjpDO93VMURG4UPXKuyRF3Vpgo5OWlxU0Vy2qLA7VAnHJUUuyN7lVFdwXf
         8wOh47LB1dSxqZuUbx31/KezjBsIPjNoxl7QpUa7U/LYW8Sns9FHpQinRvp1N17k/FUZ
         ReWx4uDdxgBwp7+PGMFXA4PMf3+CkiNitQtHyES54svJsRNPFZpoVRlR+nU7w7jTIvBJ
         g1Sg==
X-Forwarded-Encrypted: i=1; AL+hErEAj0Vk6DMfyJGPtB5i7YiABrlQi55n/rPC+IwX52/JeNlOpKxApGP8JPhjknGvCGkEyNWjivinbM1d@vger.kernel.org
X-Gm-Message-State: AB4q+uELrWyEs1FzueG0fpy9KO+a7/K+zMX8h1aQxRk03EBxYeTltXeQ
	oK0RCN1XPDurlETcpH4+UfAXF7VKr318Kur8k3Zzv2NPamA18WailjxPzmE72orkvt/32VnH48h
	7Uae9HuRr8N6KNjSiKEwWP/pT7wu01gO9bzgXj4aoYrQE8ILj5tEO8KHLPwRT4AidyfElhpIR
X-Gm-Gg: AZFdTZfkbk6UgBBrMXUrtlSKR+3N0+3j5QASozeT8tH8I7yOqhMyDboscEOVyE5lyzO
	Zl9iu3ahKAVoOF4jmSQZ27JyMCGScBPS9lheJys462FK50fe0kjQPyKujhejqLlWnm7hemFRjSJ
	pfd0UukL9yZVpPEw1I5B9zk/GyWPF0flHvzTehhkSUG09i8jIjil4RuHAAYimqX/RLZK00xZNbi
	XCEOkny8odPwinj+wTpDOUZWnnlBC9PqxMNyK6TgUq/S9nH2LF5PwFLxee4ug00tgTL2OEPk3Kw
	Gw7LfsOOeL+46KleLo5baq643fVb9Y033zPmx4UZLmxVCCo3j2AKiaGUp0s+nJaiuvMJFPo4+La
	J9LcQyk+b/JHP6UiraUsWesx3l6NtD0V6uw2UN3aisEKgR62N80FTUQtgzbIQCvOhTfJ0M/kAXC
	fv4T3nB65IT3c92nEFf43H9G/rGAZ1bAzXXTAO006SKoTPsbXngRLoY8r7KqAX86k/j2BlWnLK
X-Received: by 2002:a05:620a:2941:b0:94b:939e:f7b6 with SMTP id af79cd13be357-9504d8f861amr248574585a.18.1797574194867;
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:94b:939e:f7b6 with SMTP id af79cd13be357-9504d8f861amr248572285a.18.1797574194383;
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:27 +0200
Subject: [PATCH v4 06/17] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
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
Message-Id: <20261218-msm8974-usb3-v4-6-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2147;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AumQsUiLwdMjTH5/aI4sAzSRChMA+p64GPiW8D50LSk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bKOTlGgV+hDitdOjfbmE33P/VnxkemO6f8OO9XfEng+
 BNeaZ3XyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJVEhxMPSsfp7RJ5Eg2sgp
 FjZhWdwahwK7wsB5XutOSvYI+1xKkPIKDTg9MeSpdf7hnz1Kl2NPRr/tOzGRZ+auDfdVfwr0z9f
 vKj/X4sXLepHH9Dpr5N/Kw7uTfgf73a1LYvzQuvuT5V6v/32vpxzqdvZhK1pxR3/qS4lHfAq7Po
 qoZGmlfShbaRDYWGV92LpYUkd62UnpLxN9NNUL5j490NcVd2izGuP0k1fLuSZP8LQOSWr1qpLwE
 PXOE1ELapX7vemxZ2+zjdd2cfWWJQJTFB5vcGPvkb/56XfMj21sM3PX2Mmf+1wlxL02PyPmnNV1
 a+2Posvmf+D+cNJGW7NC1/JX0VmnBS36Z76/nlvkYlMNAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24ce33 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=FVOrAvXCT-HG6WED1IUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: NgU_xffDcBW7eLCnEBIp5yrDHQ4uo9j6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXzIpMWgZAc7Hc
 Nr5ojs627V8GBGTug9CUa8aUfRTieDBBl1nV5b2ki2oCrj/jvADSJAMuARGUG9R8pMOX0RFRBmZ
 Q8SPHfOcsZocFcx2ukfRh2Tu6crIdgmZSfkZJjperwrxCSuB34X2okot5DcwgIyG40DcUmK1PMX
 mYfEtACsHYbhhUGFBZyWDfKVsbB6f6xw5KkdoXrwHrZdjwi00EzLt1YE0CMJc5nV2xzHQnexTYM
 QQXmCnO9nx0F93DDUc9NLTdFKlHitOvXf8yRSl4iAZotlJJXF8pXlJlS8PM+z7Gy7vZBjJiEFq/
 SRQ1dtBCp+coHVfCfcYryEIeOaCZWmUv3+IRj1jPLJWI9hnd26pOtc/h13J4wkph2uN9R8H83Sp
 X9oBB5sM7x6Kh5d5lOMhhJD3rg0PnlsHY9KOMCP/30mqztbH0px9WJAKg3nDLQdr4HsWaxDF0/h
 O9xglKubC7QjNtbPQ9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxoSxc2uvIUXD
 WhtgA6yMIZMiUgXfOkAKvByE52N0CnZ2Fht4DnUohcMASPYG2RfzE25aKRxy/VFxtVoCzm+mz9f
 uUT6z8wjw8vZzM66EkeBFdE02OvgmnE=
X-Proofpoint-GUID: NgU_xffDcBW7eLCnEBIp5yrDHQ4uo9j6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
drops the override enable that was set just before it, and since the
switch to FIELD_PREP() the equalization value is also programmed one
bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
override disabled.

TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
for a field at [13:7]. It is harmless as the amplitude at [6:0] is
written afterwards, but fix it along with the RX_EQ one and use
FIELD_PREP() for both.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e3b1e7a1666f..ede53e1de00b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -87,7 +87,7 @@
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
 #define RX_OVRD_IN_HI_RX_RX_RESET		BIT(12)
 #define RX_OVRD_IN_HI_RX_EQ_OVRD		BIT(11)
-#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 7)
+#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 8)
 #define RX_OVRD_IN_HI_RX_EQ(x)			FIELD_PREP(RX_OVRD_IN_HI_RX_EQ_MASK, (x))
 #define RX_OVRD_IN_HI_RX_EQ_EN_OVRD		BIT(7)
 #define RX_OVRD_IN_HI_RX_EQ_EN			BIT(6)
@@ -98,8 +98,8 @@
 
 /* TX OVRD DRV LO register bits */
 #define TX_OVRD_DRV_LO_AMPLITUDE_MASK		GENMASK(6, 0)
-#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 6)
-#define TX_OVRD_DRV_LO_PREEMPH(x)		((x) << 7)
+#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 7)
+#define TX_OVRD_DRV_LO_PREEMPH(x)		FIELD_PREP(TX_OVRD_DRV_LO_PREEMPH_MASK, (x))
 #define TX_OVRD_DRV_LO_EN			BIT(14)
 
 /* MPLL bits */

-- 
2.47.3

