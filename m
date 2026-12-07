Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618510;
	b=iCtc46PQwMAcBtqUL2FqGxOo2q4ZKMahAglpOKkSYmkVYKGpRWFmpI+zBFMKKsONgG+A
	 ePYhk5clsGV6YYxYUhGXeUvqzT0dYKcS4670t3R50lQckx1vxZRP61JOUUeTY0pca4fhm
	 58NRBdLTCCbOnFvii2bRNyeEvNsT43u4t6A4m33vcuAsbIksPa3+u29HSXsOfSnuw1w+q
	 DWtzv4JByaDGJ+CSL5lHLzogb8m5/Z0t0PKIxRg9MliCLwTeCnOoolxQCerisOHkccMiI
	 1j+hyEHWolL2wRmybf0H42QIa+z8XVjRIkIkhzRcEEiK3Ka+XFO5uKRK4pPTizFtoCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
	b=hp0lQIe+L3/5wIKSlz6q8U7e1uVFWvjXtSS4nJaYyof7ek2dalS5kKTfa/LAqVccWtNt
	 dMwOGigzFSV8pTddoHhi0HF5ogppjKc+6b27BN5danNCwFZ4cZLFJuzvYFH/ns/mO8D/N
	 XWkdi1zhByG5Ckk6HG3rrDfQOJXpTsgB7ia7EIDkyXdsS7sJ4dcSy//AqnuPI2ejCSAsa
	 jbd81nSPSDSLBPzbZ508aE4FMIKQhc50qlzWHoIukgvjGnDERNe5zSOOMLBLPBKGdYC1E
	 LUnfNOkL+Uom1Zjg7Onv9AYM7Km6JuOsYjLvMwgpyy30IxXplfUXGK2Ri3ICqJLlecA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYEiDdS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN8sR7xU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8105B60A6F4F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 04:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8105B60A6F4F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYEiDdS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN8sR7xU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746HIu2016801
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 04:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E+PT0ra8WyF
	aLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=; b=nYEiDdS5jgDQz2gmkVa94TUW1qY
	u5l4lyYLbRCyORk8V+WcGeew78YwwfgkypQNMEG56OsFgIofUsky7wksH1LGJSLQ
	8uI0B4axrJvFLXcgi7GmT51r5TSNZjLv7CTETyjv9b5bekn5gf4KP1c9+GXDZzff
	MyIzaA1s7s/FSLx4rAnYXUUXtPRtMyvAPSJYyNZhiNFxAbzkUVhKVOYjIJFRovCB
	y61xKzGC+lGMo26dWJBZSSXynse4ReHgvOGzjN2eufvVeWa1jlSPEVWyg1j6Gs5C
	VpHwSwtufN+CrPuotFxBaoT379YOqIa3gNziApWv50DKWSXud69LrqUj0ag==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj5f5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:41:48 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862ae90bbdfso3346477a34.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 20:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618508; x=1797223308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
        b=JN8sR7xU5YJUbGiBTe+In/cqCu+Rx/oNoxowmCgj/+SWHwPnvT8TIrBr5erlUcTdl/
         kOvi3EMAggkpHuWx0qR+s3IWptU0SXh3tJy1kmaIjlG7hctMiTwz3LI928snvZu4pl1p
         xPf+TX72ACEemJCEo51X5tRokFOzFjBFhjTExVuFZkrhRbDZhAQY4Uefu6ymN9Daafq4
         g4yv2P7RTkehsQkVSbx/ciik3eYKzS+WrUssNDRcUPKG88HjxwKZo7B+52cMq05TMIh9
         iLyZazB/uhsPJZsAiPEUqYlBbOyDLlif4yQVwFxIsJx9toQ4b2acjQGC6UP9TVIYjil3
         NPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618508; x=1797223308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
        b=AAv7KChsACHD/LyUsFj57mqGC9R6JHp0huvmGQBy9vB4tAk7+O8s4NuM+/bdJZpQqc
         nxeVBsKdkDLYP1RvLEPqw0hNcEAezWmEhqxtgSqKTcJCFGfuBbIaJVDdMfD3Pr/rQt7u
         +eZGJKHtwflgKJlKPNswzChASF7QSb1IHrBdiKTFu5RJ8KSQiH/iCg+hJsxJjMnuLX8/
         yC3wdsiiQlSkGlPDTzOKcuQExCAxjZuCxMG1Q1TGcVw6RWj1XRyV1JzgqVZ/NTVqhd02
         o3pyp0QwkPqOVgzhsC1SKwCazu2aHZ1GFBkEdTeIm+77tweCw6X80GPdBXcvvASt3knJ
         zJmQ==
X-Forwarded-Encrypted: i=1; AL+hErE+3QSarfQ5hI/iNy4eW/GwCQ5eDKc7ZIKLS91pYpI7FSnV2GOf1n6MC5Y6GTMIoSfD7bgwI0bZN4ro@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q8P1Zp0UmTgyPMd1nXJLgDxxXUK2ILS6Kj1Zz4zklSfEzYjKY
	LfWMAhcaXmKDj4ByqTQnqhCiZqVWEo1+Czz1zE4LujF3nzr/jui8ucQC9qvXvvc+tHPYJmjS+oU
	1Tso88mOjf5PK2TetGFs1blmDMrulNVUc2WyKI1inkIHhDwDh2iT6sVdMg9OKksvU
X-Gm-Gg: AZFdTZdH3aV5sOB50ID5WnXHbRiXPGdIouagL/A7JvAU1jwMDPjKqHNYTvXEkFOigiW
	pZThy4yjrRWXAQJwBILSKQswBdrB0K5wMSM9h1kLd+oxTHDPpOeA7Sml7yhxtNQkN+WNRnkiXT+
	33mth2L2cOaNKhDSQfQOCa7KvE8xIrwrcSG3V62keipwExY9GqlukfOPLOFbKyUcSeocPFGI35q
	ARmjxBBKfkYLOieM/Y2q3hb2HZQ74ugRyCwHII8ZB0KuaiRwUgIaKeW+fc5OxU43hTIO3Bltp/B
	vM+7d0c0UxlXPcBHM7UkFP4bBcV0EwJRNTDWYgqHfSiJSQb+36NEbiSa/mX3CjqEvbUUNF4VJk/
	KuUY3H/na+zLedZVq1Hm4gKerteEFE0JGa+9/gOIXUPp6FWuevoWwxv2dF/xpOLu7hPnQtzwYQi
	/Iqs0BmobGu8RowDCU56jm/ZJpU3o=
X-Received: by 2002:a05:6830:2541:b0:862:a48e:24df with SMTP id 46e09a7af769-863f89c9835mr12255717a34.15.1796618507726;
        Sun, 06 Dec 2026 20:41:47 -0800 (PST)
X-Received: by 2002:a05:6830:2541:b0:862:a48e:24df with SMTP id 46e09a7af769-863f89c9835mr12255712a34.15.1796618507374;
        Sun, 06 Dec 2026 20:41:47 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:46 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 3/5] usb: misc: qcom_eud: improve enable_store API
Date: Sun,  6 Dec 2026 20:41:27 -0800
Message-Id: <20261207044129.1730979-4-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX10gXmhdB5ZWD
 t6Es5TcSxqREMsZffx79l/QAsTIg9NZO4ig8+co7DZEOEiWADOlInedN64Ul2JGP3xcjlLzhzYI
 UvCCzpVZ4n+Mro6RUCPJVCRsR8xHs2Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXwu2JjqMquJ+k
 6xvkGm4fuM3dRktkSKz2V7okOv59fDywf8MkgCneenGSiR7Uw3w5s5AriiL+fknrWLuGlXNN+PF
 8mCZUgG6T2cKSf9Dpres0sqVAmmWJd7KyDpFkaNq9SnLrZcXaMuJeP1eL4ZnvgFBEeOSV/zXT0H
 7DSU8PXXQHcS1D8V97KNClBrWOYs2cgjmn3T854k4ZBElyXQX62V+0GNAJnYea8T72SEoxKP0OD
 6TyU2Bs+BvLQG8/bXG2+X9WCnm0+iK5z5PzA5QTKZ/5PvEJdVdoGQoOA7k1gKN5ZxbXIOfmW99k
 gyjFUtqvnb0zQoIKf4HM1FiCfW64VpLXWoWZUVCDknyxrmVdyrtzAGdOTVNJI7ipmfrukr5dgvc
 N/nPCzZXV1ztkObe2KWr4oC27Yi50tuKCHSqFTZZ36ndcHDce1PfbXWZvqzDG1bb3MqZt8ez1S2
 Azh6ttRaWKQ+oS0amJA==
X-Proofpoint-ORIG-GUID: yy60Za1r0QenI6LA1dH3dSrMaFsxTsMa
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b16390c cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=iEam2xx7WbKG8qDqzoQA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-GUID: yy60Za1r0QenI6LA1dH3dSrMaFsxTsMa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

Currently enable_store() allows operations irrespective of the EUD state,
which can result in redundant operations. Avoid this by adding duplicate
state checks to skip requests when EUD is already in the desired state.
Additionally, improve error handling with explicit logging to provide
better feedback.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index b5334665ba33..9566e5373b9b 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -184,20 +184,27 @@ static ssize_t enable_store(struct device *dev,
 	if (kstrtobool(buf, &enable))
 		return -EINVAL;
 
+	/* Skip operation if already in desired state */
+	if (chip->enabled == enable)
+		return count;
+
 	if (enable) {
 		ret = enable_eud(chip);
-		if (!ret)
-			chip->enabled = enable;
-		else
-			disable_eud(chip);
-
+		if (ret) {
+			dev_err(chip->dev, "failed to enable eud\n");
+			return ret;
+		}
 	} else {
 		ret = disable_eud(chip);
-		if (!ret)
-			chip->enabled = false;
+		if (ret) {
+			dev_err(chip->dev, "failed to disable eud\n");
+			return ret;
+		}
 	}
 
-	return ret < 0 ? ret : count;
+	chip->enabled = enable;
+
+	return count;
 }
 
 static DEVICE_ATTR_RW(enable);
-- 
2.34.1

