Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397677;
	b=TswDRgNaMJ+N9oYB13J0kzAv+0tMi89v1FI3vb3v512lzMIXYsgmxLZ4exEpNcGonsf6
	 KVQ/H321TGXt8OcQjgJH151gxxp0+j9hXq8ZhbGv3cFtfa73K0ezgwKlfoUxhcJsmyvVW
	 MpsIaB+XHAxbx9JAwFkHzcvUkuOj/kU0XlJn+QL3KNewpqFvWxdochUMn4ahe5+rK2Ez4
	 voB/02XiwKYq1si4k6JuwDRA0dq5jFQM2clrwDBrziTxSw5CMCOgh0WtQwJtPpkTigZuJ
	 8eZEXeis4/gRyOJzkKKyIEO9zoUNJEXVzorDTIkERXXAiUvpKgQ7PhmWaX+yRRW24qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
	b=1KMMQFW9Mc8a1C/e5iUEQG7Ixjb4idfhJVfbrYie3izMOU/CMjRTPgvnvCcrjftOABDn
	 N337FIadiAmMtmBdnOx7SeFuWqlEL5qf9wLBB0cTJrgC5sSMbTjN+BsqDyrqffmAmkCmi
	 4twwm69a9yuhFHdBuJsg40yEb4A/UcsQcfvN17/Rn8yP2Nb9xTutn2iA1KxbPBA0hmWE7
	 3b4y7cOZa3N3s9WRFfxOqPKPT5Z8MYmzeTUDhcl10XFw0nNQIBxBpNDvnYbS2gkw7LUpz
	 s7h8Figx5dBjhqp6j0neJnm+apqB87uyxv/gfJRlNEfFgXNLCmhO1vuOb2l5nf2n9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5281606A331
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5281606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmEga3015619
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=; b=CFJ5wVlL8dhx4Cww
	TI20g3e7dl7FLxDv185qBbcmHEuV6A88pL9f7qQSsdMJgb/Nk70hE8iU9hyveT+j
	YcbkM0zpWPNw/noQmECM572kFGbbN4DvwUuA8wpO6FD/DXUNyK0kJJff/8zf2eBs
	663CZGUQOIDDEMnFD++pnRsKbX926hW2KuwFeqdJWqwy6CuEavembS6q1iu0Xjo5
	JnAtn/56cDBo7eyqW+ciYU0AMhBcMHIvI67mLd3R1NHYx091OgdOOhcUlFy4Z8Gt
	9QOGtbytCbO2cmoyFdkQkmaAUE1MCCwjL/BNEoW794Nhs8wAgy2NpiO1HZDBSrZw
	xeeJrQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfjwwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92483bd9ba5so67725676d6.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397675; x=1799002475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=FcC8qiAURou9rVUtqT1exAri3wPfe0ZCjLOhjLPSgr3qRnzWtKvIc3siXVcHdaWUS1
         5VgBTZSGF8toG137Fxr0mDAlp7gvEe7dqBmW/GAytxS7ukELJ2oWCmIktt5Dh/dEO3JO
         4yzyFHQl0FjUK0g1RlK2q7CEf5/x41C5sHMeHgaGT1V+dH2jlM8ZJ41umqEE8dJZ5juy
         C0DQnKj4G56JoS0ffQAIfrTF3w2zTSLsf82FHBpPLgkLVimmizDWp3uIFWecRRHCTpGm
         BE35CJDBGkWR5uMPe3EnZbnR+ZGwuwZt6CARN45YhPA8cBvZ2DdfRD6U+plcIgN2koog
         GoaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397675; x=1799002475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=l6NKAtR7R6j54g8ue9+LNBKnCO5efZbvVFqejG9Bj0DB5XY33fxg7G+SS62HT8imfN
         uoMjIPXQc+K8b+uqpjOSOUN8dx/husyZtnaJX/7Okj1T7SS+NKoxo+0BWhyx0sTd+6Cy
         tK6Q1E/WozDBr9iW2FNI1EkT5EV341pipLL2XBfOpktE/1GECfcrC41U0L5RaTJuEKsx
         8UVK4A9OJMUZgfyY+io0C+pRVdOO7ijn2598gUJAqWXHO8ADhfQ/912wBHwxvtLoZHOL
         sxqj81rdRwuNI7GDRd7gxm8T16YmKQWy+oxIFa1/v4v4h32AHqVEOILuPycce3zYMPN6
         zUag==
X-Forwarded-Encrypted: i=1; AL+hErHothQyo0geoXs836F7QtZFFWVvCvSog0DLS34pdVJrG7ASwkEDRMuevuVZ1B79X3PqvFsD/xpCQtjz@vger.kernel.org
X-Gm-Message-State: AB4q+uHep7sl4JuM7qsJHsXu+t77fs8VN01/AMloZHCjaY7G6fJIk1Og
	Qm9wtlzV8YzUp/QhOw6JOmIThqv4cEElOED175iiol9QsCaswExabsgo2XMGq1Ar7fRaWF4noEN
	/ZIFwu+3TlPfqYzU8AsmmQ+A7L1Z/MzJ8kAicpXXNExqa27wruLbvFNqAa79HHv6O
X-Gm-Gg: AZFdTZfoeCpzPmJ2zf0xOnRjj+VNvTElx+vdEuADHMUdEaLxljbx7wlH0hxwXhxcfBa
	tKrLqArAfFkBsQMbpBGkQj7l93HGZy+zZlKIqi+0niRte/6erITM98kJ1AfmvXrVs0uTt9S0Zpp
	9mdKuiOixCx6InsCgpX/FkaqL8Ag7LJmn4jB+DTspzfqj5gClkpAK2ioCdSrX2NGcMrX7yH078h
	eOKaHnKf1O1HasYYWvEimyF48snGAJ+5VXf3ljhp4UUnLyKDPlxTC1yUP1m8WgD6/VOI3YtrfHA
	+COJDaYSILHValMPAdD4NMTfzwHPcBu7kluKhr50yC8q1r76kX/932dJSxZ1+B7DRx2pkyKLWCH
	rDi6gCQme3Uo5NSxi82NnUebFEpmCII6bhjQD+tV8Rf0QxS1CA5wrk6dagbSkd0SxrxMtDNP47D
	qT/kId37ewHoTXaRhyELCKisYrLQHZdpyU/4JpjxFyGaPLodj6yR/9PCTx99vqgVatQ6el8xXV
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266737485a.1.1798397674906;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266734085a.1.1798397674465;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:03 +0200
Subject: [PATCH v3 2/5] regulator: dt-bindings: qcom,qca6390-pmu: document
 WCN6851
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
Message-Id: <20261227-sm8350-wifi-v3-2-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kp2cEs3gvYn2l/j6FJ5knb6J6fzCy8eVhPFz/NZQNm0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7ROrB26MEHxbddAwc+9rcafCXdVkje4Lz5i
 J0sF19fEDmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe0QAKCRCLPIo+Aiko
 1cfsCACrCt1+S/5P4RMVCR8iB3PXHrc35jYeWKsR3Lxx7UynZR4k6TW8QBC+43Giq4LluXsWNMC
 Nt1VAiZaDSN6XaFYCKiVphT9ywWkfIl6/q2aeek8bzua29yFKn4dxOj3BPHBKTivkzyeeuWvjqu
 DD22xJEtDWJE1VQYS1x84p9L+RAhtCnBo37pBn58+4s3UsFiyPwVCYsffSo6xMdBKhku5Vl+1Do
 oNGlZiLZMvVQvPv/WWpbX0hK9MpuSvRAPDFog7C6IVTwBAMrSVmsPq6KR1xPmCMnou/zHX0NaRN
 RRf6CFX79EotkW8ERQEwr1iU5sfU/2QgwVudRWNkc5E0xj40
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXzE0LvxhlqmnX
 JcmNsMGzAtqPBTYDPmoLuImJjij1AsINn5VcvmsYEV8qrovHqEEMJ4yRC5MGMPHbyfEazG4L7rX
 zGKsJh6HOFxgruwNPBvnK4sGr4W8AmhnOi8zz1jVT5Q7+yPCsOg5sz71Me6nqNu5BLrQYdA44wv
 dQLNhqzS7j6P2U6GBiGY0OE1P4kC0aal3woTK6zf0/uXmPmZEGQrpTg772CS+cmHP6aDc9b/GoR
 LGELnjN5mYt0kyArGpEjB9vI+nEzIh+dusEOQjHPEpUFcdyOXPp/YDigEiZtymWZulDJlTWE6I2
 dVMcj9NGvDw6QtckPbhtXplHsv5pEDBbTT8AbpmDNMZptknTRfAuBEOUdnGRzkhiVCBf2CYFjt7
 1/iiCKpsZXchD/8gGAfzAMv3Yi6AyMovzNc7VyqBilflnFT/xfuLt2jVqXk91eyumj/LsAksda7
 SC1aGALsZ0WxDNBU3LQ==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b315eec cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=_jZoHPq4qSgluh34qd0A:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: K0YQPR8AgzQJ7SJF2O9yTN3DJU4FFAVd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX47TMUvdLEt8S
 kRjj+t7JLrABAmXX0MdL/9mVLVfTsiPhTFxSwpB9YZRU7kKud4TdnrF6aQLC804eT3WGrUtSBZ8
 Pait102qm90NTa3bHhJR0ipzqWFD768=
X-Proofpoint-ORIG-GUID: K0YQPR8AgzQJ7SJF2O9yTN3DJU4FFAVd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
index 105174df7df2..3d3c6fa7ecbc 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
@@ -21,6 +21,10 @@ properties:
           - enum:
               - qcom,wcn6755-pmu
           - const: qcom,wcn6750-pmu
+      - items:
+          - enum:
+              - qcom,wcn6851-pmu
+          - const: qcom,wcn6855-pmu
 
       - enum:
           - qcom,qca6390-pmu

-- 
2.47.3

