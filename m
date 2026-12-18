Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574195;
	b=XHpCUhrfcjRY3OnyjMVg9UOhASUAwHtulZR7+HLMoxCf7YbMnkxqQfmIkLtMPqRBKtzr
	 sf7YpJXQG7a03nKwPCKU5g80eiGgNUc2LRf6YlVndvmKbHC4h14BPmJ/CDotojVyx8gdG
	 /lUEZSeyCfOVjIGt4upaz1mmdloa/wvNGCZW3ODeP3q9CSyEDkse2Bf2qRsnuTzHGuMg0
	 jP7zA8DRqqDu/Jug4/qnwCdpP81uvIwRNTLOMd1eZ30Q0k68lXnFZc/l4n0GGp8xqo2uS
	 PceWCbuKATLYwgGDXjHOdK6KMO7E3454p364cjzTaNJ0ZlgqsKbxip0Crnnepzdeb1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jkodmIYKrZKI4Wh2h373A02G8XtQ0Q8OqztuUinuLfk=;
	b=klMwmMdXBrdv7ilFDQ+Z5HnfHD35JBjJdopYU2jG+djECNYg//AcNhvLrfrfw57pSQJb
	 jSYZn1Y05TRvwPrcCLorspgv8ROpEDcs2rtoMt4szHenL42klMhkBVHzc5QzhBXNf5tWo
	 DoU6cde96A02faC8UB0/7wVmEMv29oko2UFbebxaZHRQcHyJShT+sKC+3T8mhlgfQp4Vl
	 JuaZq8atfSi3RJatzpNIW1FCDC3NAL9ESeXI1ks0X1QQMSD9u/WWIpRiuGVYKaE+QUdbz
	 SdlV44+WlLwNJ71PSTLB7Q36R7VpEDUsbM15Z321z0vXeO4esmn7m7SmEbMtHxO5fvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KibxsVhk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8EoAqpw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC1C606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC1C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KibxsVhk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8EoAqpw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3awVv1305089
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jkodmIYKrZKI4Wh2h373A02G8XtQ0Q8OqztuUinuLfk=; b=KibxsVhklhE4HPwB
	FdETNXNvQdhQvYSF9xMhWJ7i9p9rvEsOiqfpfByMxATL8fLV18v8sFGyS4bG0lkt
	0eXyCCPG9/AGNQcbRV1ozzfmzCo9NuilcPVyCDTgsIPnK+d82zrt3OmQr9XnsIYl
	sWI4QxQdO817+zT6KNC5j25Bq3l0kAPKF8N7cu1Gp7TZZ7rmHgwizl+LJ4KhsAI+
	sbW94jcKgpsanSpKtBQs0/gsB2ks53senWegcZJyF0gqmDI2uhSZP/Q5bVe31SFE
	OhEd7uwkz01kqVpWvAInMbsxk24VwLtxZm5rNDcX84lNLvSqtDgjPUQF1tG+6+Y1
	48eBog==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1453-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso278647885a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574193; x=1798178993; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkodmIYKrZKI4Wh2h373A02G8XtQ0Q8OqztuUinuLfk=;
        b=Z8EoAqpwsNkQkHrOMFWLDguEbaX+AusSKPPBsKnGJKCZhnRBRAPt2Mau9oq+n6WGV4
         3W4m8nl1qrrxQ8hG7EpGtGzphMJB15bVgmfbf7mCA6xERdr+h9yyAnAHcRanEbzidPbH
         gumhePQymQ89OmGehOLEZWrkBZ93A7bUXXQ8SKPzO1ip62r5l2Iogx64RIig2VyeESo/
         afR3rgeqHk7aS1CtkgB5KUQa1+9LjVrC1PRsq/bOOa3s/pZTb50dt+uLkQpmwfXF90X1
         TfRnUyb4HCrtOXIvxqVibINtAE25FmNF6/Pa06gzME5YBXlSgbTAAJ8IyeWWV5JTiK4h
         6B7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574193; x=1798178993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkodmIYKrZKI4Wh2h373A02G8XtQ0Q8OqztuUinuLfk=;
        b=pM/w8rG498VrMkNkudkCjX6nJA5S8DreixiSRWLcX7HDsGGGuza2mCqz59cCSKna61
         jhxE/25yZ/Onlzz11Em5eoov7GDsD1zj7gbycfmhRtgpS5h0gH5RKdVqq5/S3Xtpdxmz
         Bdc6ukKWmGS0eURxilO+LZ/Ly17A6YS+Ud+e28MMzpRTuUIs1TGSlEzl8SR3PoBNjDhx
         og4oI6b2pFfW3KIQLEL+wG+GlX18+Vw8RYRKgtUkGXIIXdk9b6BJvgnWKjqs3DUigJhJ
         er9UXXAScY3aQ43gvnKYiFHTC9sJK/I/GvuTwJX3simpZE9Uv9OY60aNMsV7aivQGeD/
         tM6g==
X-Forwarded-Encrypted: i=1; AL+hErEFtd7BBqNRNY+O6f+Bckc4ZIcyDRiGLHkfv7IT1Ditwkd0AAxZXCRAPaXQwAoCPkxHlh+Tuk6Fxi9B@vger.kernel.org
X-Gm-Message-State: AB4q+uEhCbnT2qO8LVot2kEoEp3TncPt2V8yaHkU42gAq0OE7frY2u6R
	DWpyaTlQj4MRuUEHIASrgSMlEEAljAfnIbT0tqSBpLxEyV0xweXhwwyfgjUfyMjHGY4r/CniPg8
	xYZuZQbsDMDcQ1JC5wxgvq3Kn25fcxSKstUNaZY2noTzZHxly9ISsQ4ufWIKSURX+
X-Gm-Gg: AZFdTZejwjnDniemJg7xZCPGap02G0Htdbi1Mb/1OOzufgfGmy/a7kdR3rycKqstrrv
	9KXsNo0qFNcF1rPsX8G9n2k4vQZ+JBubQxGCTYBI8rvbqj3XMwYmzavqQsbnt6mEYltaZCcCptT
	X13Liedm/Aq9T+jcb5A0wnqPg2UlhetLd6L7qJPCF7SbWfqarf42cZDE3dAhOiagwd8D3k0ilEy
	rBJiK/BE+OpPZRM9zpwpqkrrau1/Gb8JcHG+okkySKXRPLneUExq1HNN/KleA1aRFzpBdujevzU
	CuYEWBvqTrPE1V6i+4xQ5Fwr4s7UVX7URWPwXDN+0GGhPUHwEuXCcjsajfsEHap3K6DBUEIowbO
	WHqHdqPfqj4MWEkdZTQ37NNXc8W6/M4TC/G8o/V2mIj+l6IDAgJhbp8/75S+3xzj+9KXDFl/+lT
	SuMv9z77+9XjEbk/n7NL8WP27GT7ci9aMHsmt/SOa9vglupwDgH1kCk3cP3smlV1c/pLmcjawh
X-Received: by 2002:a05:620a:1a07:b0:93e:c12c:43ff with SMTP id af79cd13be357-94f13b3409bmr835101185a.76.1797574193459;
        Thu, 17 Dec 2026 22:09:53 -0800 (PST)
X-Received: by 2002:a05:620a:1a07:b0:93e:c12c:43ff with SMTP id af79cd13be357-94f13b3409bmr835096985a.76.1797574192847;
        Thu, 17 Dec 2026 22:09:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:26 +0200
Subject: [PATCH v4 05/17] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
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
Message-Id: <20261218-msm8974-usb3-v4-5-c57330e55b5e@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3809;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=b+lBFMdY6XoHFyFJ9e51+C/3zxfi9+l2mJj6scBmkIs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4deV25bXW+Vxxg114ZiOy0Fs2hXboCGrY7D
 or8TOuP/7mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHQAKCRCLPIo+Aiko
 1TsaB/4rLeukssxG/ofzsw6oZITkLufcWxn5lXP+e7vY7NErrsRNg7u1ZsNoqLdrFJJFtxpXLjS
 MpDjpIusSABcEd7YDwnxVMKRJ4HyFzAFpBtkSKeMaQV6RJHGO/y1CTXNeF/e59T4K/DCI1igYC9
 v2SvWKkqrha15pm1l/j84VgetjRxqTuA+bvm1IkXrHH2U15yF9fXLV1/3d3sXm44gZfnWnBfWXY
 LPZ4KZJmQLjIMHU7/JjUOeq7Ai4eDTvpyZYEn0megTGBsATbKiRybfWVaSfiFrw2J2nv7bL3j9a
 y8pDtPNOAAXx94O8eP7ASIcHToyyMHM+UIe71GGfMRGG/Vx5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce32 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=mTUWZjoPrKRc7TSpsEkA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX7TTgR39gqaup
 Md7MdtIhI7qDn5fP4JvtMgOLCvtFsNrJs7FqFFA0rjOLkwWaIVvI9HcDk+ZIJR1NV98p8oHQu4Z
 6ANRm2rBJ+CtBnn1vZMSHkefaMxR5FYgO7j0nLp84LOcwhS8EPdtlbGLaRzSx2Zak7jXm+Ey4FW
 9ghcRubC1+ZV11Pv+dqHR489Vyc8zMXWGNoQXq5/STsvBh4SWNlvZKQ8yCoLx9xYDfu+BnTJUkW
 9V/uuc1ls+Oh82gUxtIClNZ43W+vBCFX3pu3Ii0v4Q0FtBALNoCFIODKwtztHvUSjc4mxl1Rw+9
 7weUUd6g7KVbPq7anEYgoWnnxTCCBDotRG5bBtVkC1khNTcw+G5TEqnr3cFo1p8GXKa3Q7IaLqp
 BSXCIzFT8EwHa+6XPZye5bH2Pkj4PpbZWuIIsmerhSGFArb9A6WviEUr/fZ/HY35u8oFrbYEeTJ
 3IeMJdD0YysF396glfw==
X-Proofpoint-ORIG-GUID: vcOkAVSQB5wKYrGuze7QTs_TPGsa3kI4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2uqCa3LFUzBy
 6s0z5IXZrxl9oNuHd2DZM6elNZYoe7FBm4s4boIrmTAiSjRGeNQRL1Xaz1/b4kfo51J90Lkqoaf
 K8FEjTp3Kb3/bqRhZc+6G1X6E+87Suk=
X-Proofpoint-GUID: vcOkAVSQB5wKYrGuze7QTs_TPGsa3kI4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

Each of the PHY_PARAM_CTRL1 field masks extends one bit below its
documented field: TX_FULL_SWING [26:20] is coded as GENMASK(26, 19),
TX_DEEMPH_6DB [19:14] as GENMASK(19, 13), TX_DEEMPH_3_5DB [13:8] as
GENMASK(13, 7) and the [7:3] field as GENMASK(7, 2). Since the switch
to FIELD_PREP() every value lands one bit below its field and corrupts
its neighbour, so the masked write-readback in the SS PHY init reports
'write: ... to QSCRATCH: 4 FAILED'. The readback check is also handed
the whole register value instead of the masked fields, so any bit set
outside the mask fails it too.

The field at [7:3] is LOS_LEVEL rather than LOS_BIAS, which sits at
[2:0]. Align the masks with the documented field positions, rename the
LOS field, and pass only the field values to the write-readback.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index d708f06d3a10..e3b1e7a1666f 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -63,16 +63,16 @@
 #define SSPHY_MPLL_VALUE		0
 
 /* QSCRATCH PHY_PARAM_CTRL1 fields */
-#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 19)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 13)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 7)
-#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(7, 2)
+#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 20)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
+#define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
 
 #define PHY_PARAM_CTRL1_MASK				\
 		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_BIAS_MASK)
+		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
@@ -80,8 +80,8 @@
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_BIAS(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_BIAS_MASK, (x))
+#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
+		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -412,16 +412,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	 * TX_FULL_SWING [26:20] amplitude to 110
 	 * TX_DEEMPH_6DB [19:14] to 32
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_BIAS [7:3] to 9
+	 * LOS_LEVEL [7:3] to 9
 	 */
-	data = readl(phy_dwc3->base + SSUSB_PHY_PARAM_CTRL_1);
-
-	data &= ~PHY_PARAM_CTRL1_MASK;
-
-	data |= PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-		PHY_PARAM_CTRL1_LOS_BIAS(0x9);
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
+	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);

-- 
2.47.3

