Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986470;
	b=20YFNj9fMT4otZsl6c4M2j5mTGzZG6WZI5QI+u3wOoCmTbqueOfTK0SvOqKOSeZprAZd
	 Tq4zpzGL9WvPJJzl6AE4unC7o40q8qYVZF3icjtpkknHdDcm1TnI3hCO7nKiXU2k6ZQ7v
	 A7uDW9K4JHjV6NtSNefc6A4CODj0JnLy8pMDsKw0Bmdfm1j/i9ixWlUVRVbDooshZH7SB
	 5id3WCl/JkuHqanuaNlmnRUBmbfi67E3rvBr4qZiKWWOpejxLMQAenIjeYqLqetDlkr16
	 Cc6g6xHRPJ5GCROKcP2A6LwGF1Mo6FXMYI2h3MkaU4FpRmdK1TSAxyZokblXdhy/YFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
	b=MPG8BT7hKajqKNrVODUNWfYR6V145s0BL52X1rMLzJ9bPRf5ewsuUKs9JT6Wpq4whkGG
	 k8Tw6qvf67I6cdD80uVh5QQDRrgidYOlvOQqzEh3xLpwM1EqUnPqLGk8N11POxGc56Xep
	 UzFXGyzbAayJeR+snXUHyb2rvpMzl9+t2tpGEjf73lQ9xoOduadFVOGmPk//baI9u0fq1
	 hQ1SVHmp0dbphvwfzHm1G8Hrqiihsgwq5sbHe818jPmU2lryz2Fe07/tl6aaVvbkTN/4B
	 pzfDxhkdjVBeXJwqaPTJjQDrtKDyvttCHwpDmB5ur6PpH3Vvyex45ryUjQP/AoV66jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XblhKLnR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRFcwnJh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B648E606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B648E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XblhKLnR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRFcwnJh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCS53115219
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=; b=XblhKLnR5F6J36g4
	yD/17u1ptuNOivGfpbCAALiLVbRpRPoroDXmTLKwjiWAQg+/Hop5Voh/Vixna/Bw
	8YWuUhCLhK1OrHClcNqhltiU7k45Z9kGpw6IbXnNHtphljRtmXUY0Y1sNr/w+hC5
	ppFQULbakayvwzNqU8fY+jl8DA99QlQMBqzvgXYL5nMEl/utyNFltrbi/db9dWir
	J7DuARLRnFYWSx8vYERnLqhxLgH5P14IXujHyXRsxElY33ffEBmzZu/ImdJVa3sQ
	lfbxnZHJUocyIE9DikFrCrNgH9Ih5jHzS0EY2dHAlCJGN1ZKYCz6RA0av3LiSGXa
	jp1zIw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjpet-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:28 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b45655b428so930153a91.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986468; x=1797591268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
        b=XRFcwnJhI8keP6oCqBfGCqqq2Fed7N2EkjyJ+18lzoZdvlouNR8cBy22wTiKx6NeRS
         pfauGQWUbVX1xfvc3RjGKu68mAI5RXXxJYeRZkCtxms7rMPQmtOf2cXN4pGcI5UKih9n
         3hos5B4o69474l7v9+rOyhp0sPRBwdbUYrzRAscenu7c9gPwEIWEDO3tz4CCAD3UUkLP
         Pd1Y6wl5ltJ/lP3snn3RjAZ32p7EuIsgf4JDCzYnU0BLRmELV7GoDPUJ/4m+RXjBlBP+
         mEHBuGF0mZOf5Yv+sa0/Ed0aECMRxGV43ZR420x0GzMNc4F4b4cJClYY+x7khEcjkq5s
         3S/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986468; x=1797591268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
        b=Q8Nw/iEIyK0PkEU4osdDs9MJg/XQ1sSkHMM8avJ6XODC/mIAFvq5yJOsceyjAK68hB
         Vb3PlU/rH4361pT2tdtl68BmZ9dByucbjJo1PhvxHwySL0n7cNoLgqSB8e64i3/xIbmT
         8T+1ulA4s5Sqdo6xJVX/Dv5lfNnaVCCmtmBFtRRyrDFyw527MZKNd2X1zcJimNPS4Y5x
         SqZOCIXBOCHWLnFYHbAPNhRLJDp2mLS/m/P4uEWGPEss9PhX++lMNoyDNrSjFSzIdXWz
         FvX4eYdL2DadQI9Gie7B2OFGoMvHAjSQsKadzcULw+1ZCDHJPbQLTaaW9yu+yPlvtcnu
         QEVw==
X-Forwarded-Encrypted: i=1; AL+hErHbDDEq+DXeF3UYeYcnccK5UVKYcx+9fzCT7Fgipko1uygK6U2/MfrGO6IawD7si7E3aVuoqDJBarMV@vger.kernel.org
X-Gm-Message-State: AB4q+uGMnUTG/pFd5QTPY3ldAQg1P3+M3VuyYD668ALzl+CGDTzh4HvX
	2C+aw+7vkfsrdfKhcaBkGc5Xvbo2GG+wzZ9o6HKZqyfCftk64eCAyyCNH8orunI5rDa4j/tfOP7
	ph4kwiBbX5Q4L4vsm2/TVeTy6PFoVAVL1/9ZVNBGpo6sElRbt1YcmeEev+0huFTmf
X-Gm-Gg: AZFdTZfEyOEKvakY6P+MRAbgu5xVbWLU2KCSOQ6MVq8Vaj9hIP41opAQ5ikv5ntZrCk
	5jFS2dwNFPec/kaMWjVr7AhGn4GAgBVUHLwH5rMzd/hlHbgOhvPKPJPRYad/9nT2qskAyog7Rnv
	ezIQF+/ozX1g3lVq1dD8Oc7rVlaJrmyLwXTMCMa+7TLaftS8Gy8aG+hx0LrSTDX+MRg4TvdXooS
	U83+9GJ0K25EBYlqYEnxoX+H4t/wrQs4Kfd+aK4gxH9IzXj6FLUYH05sIUAxwLP+jMUcScxCWBs
	E8DDymrBut1UrvYxRtDLlxIEyEbckW7fF1NvwEnrlp2Ir2KzXtwAfG35I3ZN/vKSdRYSlSL7hAl
	+6RBGmkkqYmllzy4zPbYPdfQIIH9h++D9HCecUTDCCljpArCxF7mfjJ6UNu9KGsdVCRNhhOORpp
	U=
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ba8281f0mr1773777a91.44.1796986467607;
        Fri, 11 Dec 2026 02:54:27 -0800 (PST)
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ba8281f0mr1773754a91.44.1796986467151;
        Fri, 11 Dec 2026 02:54:27 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:26 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:47 +0530
Subject: [PATCH v5 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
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
Message-Id: <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1032;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eO/TJnZ2SIk/YJneXgxGAEfprr0DLuOEP6u+lHuvGFU=;
 b=OlX3DaQkR7kRGIUmvsO4COe8A6tjCgLpPxs+nbJqvU2NFBwbe70NiR3pwBlOcfW0jLiUxVhJy
 smy2jqy2JjjC3mVwX8+xEAlhHmcti6SQL6oUj3LqIoiehmpipnJFUFl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX11vv5crwWfzq
 r+d7bhkEF02bnnmaglri6FVRCIYAsvUVrNvzZNDC8MEFhPXkOsZo1osaa/LL0jV210VPDtYq/km
 LeFhLLBk8Zh16qjfulADp/ueRIt7XvNw1wJe7xPU4D1EJeEpJ3vG28kHkPi0pHHWKTANny6RXv9
 +Y9903Rw9dD8nXNScddmU+t/OzRI43zFGjkz7ILn9YB0qrALJPqMcGv+/eh6TE7kFvztA+4jVq2
 Zce9RJtu8a7RO4zymHE/+MlNSSZH6x1P4NlnEZ6kllPb5x3kWJzOsD6Ko0aAKWKuLVQHdXGoyUO
 dJJQnNES+lginCTgUTfISM3f8l1O0wX96NitMaYhLWLzrfX8lpUL49aXyrlz8l7FIEKOnoQQn3x
 9dRmkvTXUlxIl6YgqdTKtEs1w0lTdyEKbo6Bzj1MaSVU10VVp3aYcj++tVfmZv2h71aBHdJl1I0
 ZbzT9IkP8ox9TTEEqvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX4cRDzqdty7RD
 0q8UFDPSCUKfitv+rViLQG35JuF1suekKd2Jwwk1yrTrXDsArSVhXYx9avpqIaLTZhGmN2EiZ+q
 ORlg+BjCjto2EGk5Q3DYtKH8feN+k3E=
X-Proofpoint-ORIG-GUID: GYWXadUvY1Hk8Lz8w9-RY3HHfA3VStm_
X-Proofpoint-GUID: GYWXadUvY1Hk8Lz8w9-RY3HHfA3VStm_
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd664 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index aa0cf0ec5b93..430fa02d18a7 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

