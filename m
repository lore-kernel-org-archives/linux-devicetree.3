Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619650;
	b=5OLlxACDfP3VDwp4T4F4RuK4/5Sbcj0dlvTH6+/1zIh4CE97940c2p3P1O++qNir2iwE
	 5gajlurh81OjnIXEHYMEvPacDmpb7iKDQPqiSQIwOUS0BmBvjd/1AFsVH07y+cQPscx0L
	 SRUHI/HfFg2tFk/M0bvhfHNwlQDrZ8lxDZ/1x40xTt2KDpEi0XNANBh2C4NBWsvDN95gY
	 VXVWBERXN5g20uTCVy/3jFlpShdrnh02NSqi+7Ypi67YFHSwKPpJyaUQWaUiYZxWsrGBe
	 sIi1v1L2xUHSeklYTmF5ST4bJd+zxJkPYti1Kj3b9hcMeRCYJ8OkeuAUfAtkmRqtvRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
	b=NNKvouVOw/v9H/mBu7y8QTs8cTAsFaIm21RyAW2uiULAZZvyOSXrkRGRtpQKhi1OsNFU
	 y8CzGhghwz5ilrd8XZIg8m6UFvw+3JnuoNcnpA3CHNclI/P0sLGQo0zp+FnwghsKkG/VJ
	 7j3xB7jL31Bf3iC/iWf7XOItvs6YpjIA6oIIF4u/s3Y5EufwjagIwoKMzFMu3bdjZMB/r
	 +AsmzZW1FEACRZFgqj4O9VIgHzI7bRBjvq3EfLV93OkKMa+lSIkBYogVvwfBPBXWLZ7f4
	 R3d91jRw68d8KJVR41+FP2UPQ7B0HSCFHpwIyHYWxcypicQQHrjvCdiCp9AG1cpQjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hOJZGv8g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXIchLsJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3551B606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3551B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hOJZGv8g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXIchLsJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746TRr671565
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 05:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2xamIuegJ/oOulIs97YshX
	YARi7V2vf2QyDXGAOx4xM=; b=hOJZGv8g8xK3oli+y7uUx4H8DuQf/MVZtCFkNQ
	Gijiisyt3Of0I/R3nDE29CD/T5vWIcoK9x3iszI6g/Szpsb1wmDCQphElhCg0ZRS
	ATwdj28nTFp6+oZUic7ayVWsZdkLA5JWvvZdk/AIc8StoMbFPsxHxf+x3Hc7Oksk
	HzPkQufgOa2m2eztmWywx0XxfVjee03dq0QaGNpaQXAZDlknNrn3tQ+Liq7pZAeE
	aJZ7t18II0PNZUSbTPoMT96GmML+Cyahh7l9nx6U17ljjA8aLyMLbCELtVeBk0qp
	+D1XkRA/63dxt9nHEzH5cudi27JmK4gbd6eilhaztpqGKvhA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshnjem-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so2553090a91.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 21:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619648; x=1797224448; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
        b=jXIchLsJgLveqgx8S03jh4VLKHDhdcQZyZ2VrgEGd/EDmmmHPiczwatVTqD8rqG5Jm
         31x9WVT97P54pkSIBc0NAOt/Ioi6TYehCK7bzB6r6hDGEVqO8yMRWIggt53/dmGJJa/B
         Wc/h/u8RHLsHqGPoTnyGua78sLrjFWh1qbBjSGn4cCHzNSCbwjNuhSAkDxlo/86E7wpJ
         xWnBrD8i3K3v6aU263vgW3rADFLWqUymudHKjZFcWSBjmkLPAhqixWooZMGAhF5sWUWf
         uqG0/HUFgxXfXJQuDSbylFr6eYbKlGpLrTFFgBpssfcrhoGJ34uTJv6mYdQ4p3ZkKaMQ
         4SGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619648; x=1797224448;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
        b=Lk3tZJZKcKXolrzmUeyS4wXkHQgy4yTOINSsJT7Y7STOhiauA2om6Ni6yR2hW+A0lm
         ajY37sUmu+K44jFDRhGTVTkTPa6N6OeoB3/9B6gvCHoDrwAQ2kcO+VCMf2VljtLOnbCP
         zEyf5xOzJHFVT2xCe4Muac4myTXDG2/z3PB2kYP4qvUfOcMBXLuG1BKDYGAmnuiTdIZu
         U9Dp3IgdanuI+yua3oYwE2o9Cst/iLYhT98/yAQfcThqUUOm2M6OfXJkB4gq6V/P8gUe
         vjIz6XsXOpcTsZ++MUPqDZ7h8um/Ojhj8kfDxCZeJ4d3GaSmAdKo/qBrZS1MeOgP9uBz
         vLzQ==
X-Forwarded-Encrypted: i=1; AL+hErF1m4HR7xV8Bj+NXY+YHVPnIy0irAyTu5vQbVBEQIu+FdSclD/ZYyuB1r3qcBj8Ta9eiwEpTOPJUQ1K@vger.kernel.org
X-Gm-Message-State: AB4q+uHZbTAkMLNZ1ZlurgTTV2uf619J8C0gjBrQu4HVZLUUt58ImN0Z
	08S29aYHokK47QWHjOp3QpicWSySuZCsz7kizzCxbZ8gPcU3KfnQCmKp52tz2xZ+vUkyoDHPdsf
	nJDl2pa6jgY+hXB9Xaz5rZPx9yhWf2oarQmY76pevYiKLbQH8PaftxCpK0pPDLYx8
X-Gm-Gg: AZFdTZfPRLOoK+jYtMcScmr3GMH/tniE4CCLjshUnwxBnAnETLYrK01aZz/5vwpiJez
	vzr6KI6BCGuFTbxchmSd6Y5QU6O8M3NkYRCmZK2XJxXvEA82jFKeGWmR27dvm5KB7JrbWNfvSvR
	xsc3tH+sPLZaWB2pFswskL6IBcrb0B+ZgoAnrY5q9xy9jTSuXIFJdZP2e0W1qxz6exoBzql5HDz
	8u/AxGOZUGewxtzowiPajD3uexfS/qPZUfL/q4tkEO+SPswUxVlWopsloZt1dbuXilk3PHfr9vE
	VvKJvQ1Qvtw+oYOd/4NswUe2AwU+QO4dvr/lCHVrwBEe2uqr4PJ9PEMRwaVMSz1MPnHFpkGYnCw
	lZ2okDuU8rW2MFkhl/Aoub4xypMUsc8f2i9auuQpkKBGbrjhRwuIsD+2yXa6Ai0itkJlX7AdERm
	MGeUo6morXrZLyx71XiUML4Gu4IAOs
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b5e0651439mr8820446a91.65.1796619648215;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b5e0651439mr8820400a91.65.1796619647673;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5306576a91.0.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 0/8] drm/msm/hdmi: Add Eliza HDMI and HDMI PHY
Date: Mon, 07 Dec 2026 06:00:17 +0100
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Pyw6CMBBFf4V07RBaxRJX/odxUeggYyxIpxAf8
 d9tIe7cTHKSe+/JvAWjJ2RxyN7C40xMQx9BbTLRdKa/IJCNLFSh9kWldmC9A8cOOusI8EYvA/X
 WmrJtS12VUsTi3WNLj2X0dF6Zp/qKTUhLKdERh8E/F+ssU+4nqP4JZgkF7HW12yqtLUp9HJjzc
 TK3ZnAuj0ecP6vI4zjFJ8JqF7VhhBSicMh6fARIHqkKGRufLywwqCb+AAAA
X-Change-ID: 20260824-drm-msm-hdmi-eliza-b3da5ff57851
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2922;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=8ublTxAyuzLXrbLWX31Jfvm2kjhlCfDdkGvKuGfi6w8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1ojlWPztgYdz+lSumZBr8gChC7KUqHAdLxv
 qj7IHn66+yJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aAAKCRDBN2bmhouD
 1xOLD/4hjcJIIb9W+UgdRkgrRMSQ16OCmEJXP5TJYMnEXYjZN6xhZOiv3fX5gL2K5ztzLaxm5Gb
 OAxw9Bp9V6Uu76oK06CMpxUUwg0QRvPkPTx4ORoI94s/rLWl1U5vFJjlug8mzth5t5BDwAHtbof
 tcx5MLZ9m8RZ859tlC0862yaIdBLzH+jWsVY3jIBZy1WLLh1vDEbVv4bX3QOVDemFrmdHEMOHFy
 WR4saWJ4Q2iuZ41JpYInxndk1JtVDJPpZKJWrdSMXbzZta3c+FvzrSQ97yBNILznJYp43f64URN
 gpfMT4aMGaYGyvWjkWy2tGhDh6Zm9GEgpUv4QFqSLyUy7uRuRdmucnOD7jp759yTZtW45BDWCdJ
 GC7477I17dn7FhXYR5fd79ZnJQsOmrmjm+ZVoT02IVJykQzNU/A9TRZO6IBVjppOsnqDJZnhgGZ
 uX+qED7z7KL4jI/6QdDB9AgDmZQBznrjfMB/bjAV5YHHKHen3p+eFKcoOEW4hDibGzftK+lAxvK
 ZUj6bNJai/fp9TCS1vkT/bkHJy5gVqIyYS+Z8cRlLzqjwGNh07gE819qDIhO7mqfuknNHau2AeY
 TEXTMHyBGazqIXGY+Z54gRWXQ2Z2vCWBsSHgURx4u1XKeMFIS1AJV9RtlM5xBCueMXTdJ9NzOpT
 shtFHB6v13/OxjQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXxjEcGszehlhG
 r3Ko/R8afQ0evXtjzK0DLHpows8TlOTS6pZlrzMdh57Fe+jHjlYlREbeAL05Cnd0IZBngiw4Ji/
 KN3W03sf+ZOdr8Jd6SoBL7qKodie8+E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX/PNrbHDvu0ad
 /Vo/j3k9rpBf8F1o6OpoOCptYjCYazrwYotc8roVRY6b1GTYRHyQvF6P+WevTA9hUVndCjVOK68
 z7cQbu6DO5aJ+CxHGUjoMrukvTxNNoRUBnoVWvjprW0cSCi8SWRCUtdwB0s8MHJ1hsiKCUxd8UP
 e7TRd3osTzSi05wMvcYEdardYrVEZdO7j+8vOvxDyBsCguK1yFlYVIxjjR1QBAALlkeKqEDx4v3
 mMEQf+ezOVCIkdwjLfTdvaq+xXwKOnT4EscU3iFWt/eVywUzFVTVFlqYtr+fpBUiXTpBwDbDwAe
 P5Zy47ak3lagdSaXR0ygyTY4oL4gXQmjwgb91CeRAUKRU5YeytZJoZQEbsDo5st5/vk1PumLvQL
 ZO3T3wnfaoI7E44QJfQht120KGzzz6Ne+vNMWr1uxjZlx3roibc8v4I6+e+zxjBB2oQAG2lMXtJ
 B5gQ8rbSvU/yYC+FqxQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2F9TvbxiLr9xKynHWmIA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: TH89LzozGBrnimv3hHCDMoUagZFQN4lH
X-Proofpoint-GUID: TH89LzozGBrnimv3hHCDMoUagZFQN4lH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Changes in v2:
- Drop applied patches
- DT bindings: correct compatible in allOf (doubled vendor prefix)
- DT bindings: re-order properties, use generic node name for phy
- Implement review:
  - Handle runtime PM resume and enable failures, as well clock prepare failures
  - dev_pm_opp_set_opp(NULL) when unpreparing the display
  - Implement Sashiko review (see:
    https://lore.kernel.org/all/20260828141923.8E5F81F00A3A@smtp.kernel.org/)
- Handle different TMDS clock rates, including not-perfectly rounded
  174499999 Hz
- Several Snps phy driver changes after more debugging, including
  implementing proper recalc_rate() callback for PLL

- Link to v1: https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com

Best regards,
Krzysztof

---
Krzysztof Kozlowski (8):
      dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
      dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY
      drm/msm/hdmi: Split PHY init from power up
      drm/msm/hdmi: Add support for PM OPP table
      drm/msm/hdmi: Add HDMI for Eliza SoC
      drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
      arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
      arm64: dts: qcom: eliza-evk: Add native HDMI

 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 +-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      |  96 ++-
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          |  71 ++
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi            | 103 +++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  94 ++-
 drivers/gpu/drm/msm/Makefile                       |   1 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |   8 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  15 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   3 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |  44 ++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  27 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 149 ++++-
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  28 +-
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c          | 740 +++++++++++++++++++++
 drivers/gpu/drm/msm/msm_drv.h                      |   5 +
 drivers/gpu/drm/msm/registers/display/hdmi.xml     | 140 ++++
 22 files changed, 1570 insertions(+), 29 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260824-drm-msm-hdmi-eliza-b3da5ff57851

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

