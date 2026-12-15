Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347986;
	b=z7ixigj5/iDXvbX/yYCuaORQcBqh2pH4sg5LS9Q0/NxX6BNihoamoTswb8aGqyKOMcY9
	 8Fz7BFVX570zWmX8fs3gaUF6UnzQczJXYTwBPDjnDt5C+iaici0OMwAtQz6zGqtEiUJ9t
	 nrqnp5tVovYGVcpfJZjcTdrT+k7pLLs9lfhUF2M6SMzZeaH9BlykF5XVUxqLW0HoZLNzL
	 0uONp+UxBe4mfw+FfpiV9wJytsVaM7pjlVZiWYEyKwgY759kXSYjHvebXZo4zwETH2j8T
	 jrTkMflH9Z5QxO31+mg51So2HBSCcshEvSZs93KwYoshzM2+uq7CFjr/2GJ/ihd9yBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
	b=nEFpenExtXeoI3B3BzeWA1FeMVuh6WM9yKEjYZ7yfvT+jZzzS+fUCyGJKJg2rbCt/gPh
	 FS9yMAn9vxYiNB1qcI010PHLF1VSkF4njlJehKAYUJxEpjSi2yBi3Sp2SWwKotKrcrbAF
	 9VpdevJBpKqDaKMJpWDHXSkuSNGCuSfKohA1lI8sAj6fAg2jP5lb8YJolEbtMunH0vW7J
	 fDYDmHo9DraWhfaBc7qHBIRCLkElh+jak65n/DEiPoRPFz5krvsanp4wl7H6No1SgimgL
	 QUjoRw8o2bQeT19RdmttgzX3JGtoqw6aOhQZggicpFJ7lXAtopL6fLoFjVyA21lj8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUlteEN3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f3V8XGmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F09C606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F09C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUlteEN3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f3V8XGmG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1v1L3493912
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:19:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jECvWgn1nIxw83dMP8qWK6
	nUkzk0rt1vBLMxpOvCgSc=; b=AUlteEN3cgnvsBUYNmSBvF12rDlkBlbP+1WiXw
	zboNL32gbkRIYTD77ygs62qk/Q2zakVlg9zAH1WUVrUkBAEJMYYqHn4XpoIMtK9E
	vNNlTpsehf1Nyui6GixfVZcT8ysLjWfXjWsW5UlEKD3tChoYC5LBwOm/zMUc0VTk
	PJuw1zZa9EcviA1zfICfNzVXX+OQRM2huiXGgdgzoiB3YM97hv/Ac0MBDKR0PmGB
	huCZ3biArt7+ciggq056srnAen2vFfxHOWIpYcpsQhbZXjEONjlekw0oD+5Uwbt5
	UcUTmrzcPav0k37HDfugIVQqV1Oiqi//CMKMZjnPpzEB9NFA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab43b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:19:45 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so268230e0c.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347985; x=1797952785; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
        b=f3V8XGmG3R2XQyTlTTzxjeYqq5wdUIBGvn9YHIvPWy008xU6JbhJoVkT5izB++gSiy
         AvGNlfg5Sy8lrpJx38bOz1+WvvkFS8dd7Sk2gtfoqJeM9DBLs1qzOIkgcETS8VmR9D3n
         sDDGqAWNWm/stLnI7ojJZgE1W89eXsQ+zDw51yxIf9h7pngBZM5W8dWiHsjuNi/BOUV7
         GeqV8UYTH5MYXGlWV5rNoPwotIMEZVzmlQX9Upbk1RKnyNJ7rPUuqFS+zzMsIIECQESj
         lfACkjYerk/j8uefzbuZOvdVfUyxSkiawDEwXgq7eDehwFuvg2c6SOjFRL1bOSZrheoo
         9H5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347985; x=1797952785;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
        b=hMnp1nfmCfV3RavU68QbaMyCye3ntoj5GMpgwqquXO7DB0MqkrW3akdgJlk/2yN5zk
         KMVyUFSc9LOyopRhWIanMJMjQ5/Nik6ivqk+ureuysaAQSblB9TwjxqO4IuPrnWi/eE8
         HvCgdkp2h/I9Kw3/eNVFtqKGuqWI+450d4PLu97EichQQ4KzuHBe/ffoRBBvQ1GZNeNt
         jHcbTtnH36tabctUY6LS7DrOOJwaf64Kn1xvgwXsTZaq9X2TlSuu3R/Azpb5hnj1nwEa
         Vj/7XFpb/8wB/fQ2fY7GF9cD1umqP/eXvEDX6YmKLFkj3pO/Ki+SmTtPSQ59p7wPhMyB
         WCQg==
X-Forwarded-Encrypted: i=1; AL+hErHCE0+6khcTLlpQagEW5xw6SbtMOTWYSKwKwrE4Pn5yIlIMTckel1sSShnvcLm4ILurP7vIfoE4RGrg@vger.kernel.org
X-Gm-Message-State: AB4q+uHTNSxxjN3O+HRYOyTPwapw4GzP6m0QMH3HbgC4KQTiV4RRCz9e
	5M1QFAnR56a+JFAbvtCZeoCnQ/mF/lCa7ykyHBYbqm9gnS3ugqKmatmg5sXXS0qdcjKb4sH3TuP
	XxaCQK5SASsMyuS+1ab5AkXY0wsoabI4ZhYDpWsV2GNFo4EzEEedmhHF9FciBzmYG
X-Gm-Gg: AZFdTZcQFL4AAaCddKAhxiizD+VmNQtA9QJnmo8EekVRmFPnkdR/wDvLvptvvyYRFz8
	VBHnguKhCCQTmEIyXlsfNkPY49NiotqutpQOJY4dCCKz2dmfLCwFZ9dQbc8WzPdcr3ARSXVYG7H
	lwBDEqp5mZ+evDerGm0ZdbjD7BDEs9DNKIm/pTPd5NyXXjPBSBrC99E8tPLIdFCv8Yh55sfEuZt
	21jlTn+DJPwUV5DlrR8WD6vFS5W4FB2eiWi9KGUlEN0XcLNd0UAKUR5lsgteEPTBI9BVl5soHA9
	qMyqvWQZ94NlsO0R8wv7czfZc3Ecj11m60ATXERPuyi75Vh0C7FfhZdFaBF7JwzzOLhRgHa9pHY
	zzV+EXDKBNonYt744pyVQtVguK8ctcYMrg8zkKTa4/sLkrAIqqFgjQxc55jiBT5ItHltGNlJJoa
	KJZ5n2lSO+6TtQazSelJi3LBjAjXSK8TdVXHmRg/WN5Ouq9wmr/3OjoTBzgsVO71V8D8eP9W4/t
	Q==
X-Received: by 2002:a05:6122:4895:b0:5f0:1113:fa02 with SMTP id 71dfb90a1353d-5f180241c92mr4895528e0c.23.1797347984664;
        Tue, 15 Dec 2026 07:19:44 -0800 (PST)
X-Received: by 2002:a05:6122:4895:b0:5f0:1113:fa02 with SMTP id 71dfb90a1353d-5f180241c92mr4895497e0c.23.1797347984243;
        Tue, 15 Dec 2026 07:19:44 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f592bsm3992759f8f.25.2026.12.15.07.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:19:43 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:19:41 +0100
Subject: [PATCH] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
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
Message-Id: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIxaIWsC/2WNQQ6CMBBFr9J07ZAWAYEY4z0Mi1IHbWKLdAohI
 d7dAu7cTPJ+/ry/cEJvkHjNFu5xMmR6F0EeGNdP5R4I5h6ZpyItZCpzINQKgiYPmaiqmGHXFiW
 P/bfHzsyb69bs7HEYozLsIW8VIejeWhNq5nAO8NNm679FIrUN1uz8v6c1RD04ZREmCQJUKkWBu
 eyOp/LaEyXDqF6rPYnnwpvP5wvRSdHu3gAAAA==
X-Change-ID: 20261215-seca-tcsr-4099612efb68
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1427;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vWPe6GgNxVDcOh1g1zdoVhPTyM9YawhPjslUfbldwJ4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVqO+4mkjSr/Yl41j/IDotYfHZKUSQDDdh0ii
 8lg5OORRm6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFajgAKCRAFnS7L/zaE
 wyvED/0TyFDWYQ2nAwdsHIOtnsqN8d+6xcyXtqHLree10AZ84YgxBPeq0LgB+Gkiyn805hqnH7H
 EU2A7ID+/rPc7xS0Lf2FZ9COn2tsrCmPWcMt//DGLGKcVPycJupPJBgUrRxQ80wFHKxK+DUBWu2
 SWpwmVgx+s2RvVZ8rEwpacYpCgrU0bpfVAqVKNU3FSUiTnGvL5LwPHxPIKXKfJReK/pGqK93mxo
 8ZCh0Az+apsAqd9UsNfM3xw9wh89hQPcsH6E/odmVVbVCSOVqpAlOAHIDM+iThagdM+uJJDAK0/
 /O9DgpejxAltDvX/WK9Jg89BkhNcqwvWxCKHKp1hoi9Hh2mnogeKiEYtQLWInO2avK22mZ5iPS4
 tfEY85wYvLfyCMOCrM2oxb1l93pi7BNWdGiyYirTVaY9vy7pb4lOfBTkdN0fnbduQLcj/EfQPml
 wYa3h5GQGBp9Wsfa18yidB445VOn5AIr3wxrdJPdxF8qm+1I0SP+F3jONaQ9Jfi2e3UstMRLUVG
 bfj7PRVsYsPKBVSdYP7b/URMJ4NjLJyflDAZvC8V500SBqVNLwQ04d6S2AYGCDMWKMhXIqNRRJ9
 QfEq1RhUqUbh5FXUwrqSV5P6gUHMPG1P2WCnz1LXwnuRYT0GkAgDFBbydrPwXU41rMmCtAL468o
 fYCltpL1iRVJtlA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX9r0G4kpFZjHg
 24sYl6FjLgbrivX7Ty5FzFzikKg3MTTjM/ZFG/oDjhgEQ6/sfbyteq+tRtnpkzVl0X7ZMEyQa/O
 GY7e5UTU9kuT46GY+xH4M5uSmqTyGvQ=
X-Proofpoint-GUID: gda3i1kpbktlpHhNBPUBya-LCrSsKjZy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX5pzfdrkugpbo
 odxhF86vD0pAg3HZyIT7sWTjDs2tR1gjVx881+q/uw3835Oy4btNQ5F8DLlunXY8lPI8+DscbA1
 0smFzY+yNHBfrUjWM36LrdE3ZEXW2DbHu+/MJzkt0cZthUNz4Pn5MWugYsgAZfy5Wz/b3Jy9tHn
 DyK73znZMAHwmf/OoRM8YN3vIa4KL1sMbRw7khmVA30i5vP+mg1Ff7T5uO4lpAcKK/gB5w2/jsX
 iYAEu+U+EVhRmBoeXQFtdjzPPAFppdJVJWulW+cBF79BnP0EcEG6szU85n4AQwd6vzVp8dirqe+
 SHCjfW/RGGrP0Ht2BkHJ+2w0KSMRgx/AfFjiCXg3HyjmJ9RLpBEGns9yy31rf34ijretbofubkt
 3rodRt//ID+19VyleFziSFWrcK+vAA==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215a91 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YfGN1eLOjXHYBZ4ghuwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: gda3i1kpbktlpHhNBPUBya-LCrSsKjZy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

Document the TCSR register block on the Qualcomm Seca SoC.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
This depends on the series fixing the compatible for the Seca TCSR Clock
Controller[1].

[1] https://lore.kernel.org/all/20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com/
---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
index e8a681b5e6ad735e67dae93cb6678730f9ac621e..9bcbeb7a932060166bb48804cfcdb06d634104e5 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,sdx55-tcsr
           - qcom,sdx65-tcsr
           - qcom,sdx75-tcsr
+          - qcom,seca-tcsr
           - qcom,shikra-tcsr
           - qcom,sm4450-tcsr
           - qcom,sm6115-tcsr

---
base-commit: 5fa7aeef795f0a0e9803b0413b57983709ceff5b
change-id: 20261215-seca-tcsr-4099612efb68
prerequisite-message-id: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
prerequisite-patch-id: 43e87e951b0b4336389ad19103cb14b36b054f6c
prerequisite-patch-id: 68428bd91eb89b4e776c10b9d8327fc94cd04132

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

