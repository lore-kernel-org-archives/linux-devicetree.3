Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479830;
	b=aa/ZcmPV59oGt+XzFOO1tjOtusg5TAu4EcgC6CxTGGzafGvAjtBRHvdEruTLen4qbpUI
	 xAGcS5FfqVhubNH7KWkXZnDIUwA1b6fjK0LrnpnkPihv6rMKCYGlENLpyWIrdeUyc9DGJ
	 9J7AbuS30RHQWtzgBcuopWlKbYKlRzac5/5PTy2MM3cMeD2bbu9ObklOCzNr3aRBIjgQK
	 x2Chbpw4DaOfisMHDeZful0lSVTsanVhZWfUeAr0+zKdPXEtu0kHhe6t3T1dYxqneTlIj
	 hBkHnG/Dcjv6cpkk9zAq+sQLBnJ3iLJP1SB8FOavcJkqwncXFb5PYMhYD9T72ZOy6hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
	b=fAmmVV9iEeyS4KhROX4wv6dCVNIni9zlKbPRrdjlghtwbgacVvAEdZDw95wSSsoeQrpT
	 IXDwtzWbPIOSSBEtbgUKK0+9XSRZJbp7jRqBtLL+pqNRLnYpukKpP3ugUpS9BPsVx8YXA
	 6myFeoewC/utYIfJprh4ffycQ+kkUPvPBKPG6Gj1wAENKi3I30X3gSjJHWwOi3pnF/k7+
	 0K5oZPkC0ET8Qvk7phf4vUscnAZBTTpCG51zJ/7L4ZxhQoc6hWVaQv8yRZ/deFkv8QOSE
	 1TIdIeL3xG72tWE/3Y2x5+1KMrf9z0CO/wHdPR5gwIOBoNxZBPrnKF8h3ELCMpv6NlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgFd55dd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1YI7Ktw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927BB606A322
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgFd55dd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1YI7Ktw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bAOK3529037
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=; b=kgFd55dd+DdW1KXT
	emxRzW7ACp5yATUls05R7oqsPoNpraMUv3FocuW+6yt4eC5J8QSLfzrapPZGk1VV
	kLzG8CI2lcNLxHYS4dpjPKtmrr0H+6rRkj1CXcPkSeGTg5BKnvMh6/ZSulTeGbzm
	zUZ7zM/zL2XE/JPoJrlPQCV4uYmc1T/JOxNAP5PibpSQxXcRj6cs/yetq/qjswDm
	cxB4uPT2k+A6kQytrHSyeTaZCVfv/l7oSHNNNHH8702L08UkmS8SpfTOyy8tAs5i
	uLUHz/yBTNgbT9zbGdoNN+LAc0EQfMW/ORAho53NRfZoIi1E6Tk2ts5zCl6/vmzO
	tibVOg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h32n3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:08 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e052d513b9so244449b3a.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479828; x=1798084628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
        b=N1YI7KtwJxjZWlhnCfSNrWDD0I9VRRsV7WyklSV/8JodCbDFyoLYzE7755uGT7moMu
         gjE5dKrUO3FZFQUB4l5UpuRQwHmDT/uuhsHqpC6iMhoBLtji9D/vdNpZua2QYoxmFjWC
         G6vNMY/uTBIKHuOSi+f5mlSs/RJF6Tn/71cvvT2nNhEI+iIlKUo+E2fS85fq8UFFMCZy
         GJtt1ERneSglbDpt33YWduntIW1c1nrA8TznLQGmtxtmoviUdhVididHvP0b5CvAjn1Z
         ELwqFUIXepLxSYp+ck21uDB/96ABJ76xpBLsYJQalOjj2CUUWpdkW0U26ds9i/Bn3VcN
         ZvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479828; x=1798084628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
        b=sEt7ErBiuURN1KQz6ymQlbE3O4hfstWo0LQBgAUZG48OxhOgf+oxotLLLVaVACYHGF
         T7iJwtnrxVLuwp1Vl/7eF/GYAtnqy7nhh7T3AqMm7eRV/bGDtuDZmNK+slLQTHS1ZsDa
         wvuKHz7BtTlbpk9Ak5w/HWuLIejoJwvpx9QRWZRFCRubH3DqvrwOpL9ruNr98Mu7CGAv
         jbghaP/CatBjfx7AdKNInvCrhyRVB41lp2atHQDeht7VWhem5uBylM8jO4HovbyOseIE
         UcrfXF0ArKziQ/wxlYHOjU2/+0m02gk6uTEmlxGn4XhTl8H3SjZefOIi6qwFBPhjjjsH
         yCZA==
X-Forwarded-Encrypted: i=1; AL+hErGydF8Rms8AKunLqxrHoYvCOdYUIXj6jfzRZmfwkdSXoRxbFeGpxnwoBLPCo0Ny/dlXbcxaCywpYLxF@vger.kernel.org
X-Gm-Message-State: AB4q+uFfu9rZTwlVLIYrrX1MliciloAdK9IxL8xJgxT/VjRX2qdRZxB7
	WR1RcG61Ufi42pRiF9nH8PtdICbxR4bSuekMbKTCp9keGjjp3QPPDflniA8H+N1k/slqDrzZVn9
	eXW734ONmLZXyntHI4jNjTtUWuRtsbiibeNSYZGcqBikJRNw20iN7Vr9trsCOPIFX
X-Gm-Gg: AZFdTZfJwqu9wvGkhdNIHR1as4abYhP12rWQdIvwzHCGNPfNw6Qluv438QSEbFd+R3k
	fa4ZJouu2eRqVDVnrggT449UWgkyRmUV+hU/jvOAt6JTTp43qwLF3EZzqut/mj2EhqN0jArU7WX
	AJOJjY5t+YzF0YFcvDT6SIk4uesYIjf+pEFC9KNELy4mcMQPu2TAOflsR55+EyMZxbOFHFaonqT
	3RrgdUCGp3tj49ymr6QecfvLNrcSaDSHZ0WbWYkmMj3FCQMmWxeyLVba/U1g0L6FyQEr9RCTNPi
	HcJ/TY4Ibv8IhaBkrQVB4NjsbiJzxP3JCFi360x9gqQuIgemTx7yozvpfzhYspgC0W1veMqo4BD
	gbt32gapm8uJABOftdP8Rd5m2LJha798+Ivf5hlNAQLDsCFEw16yajXCh3rs9xQbzpi0nCVZkzN
	4Xp0F2lPto
X-Received: by 2002:a05:6a00:988:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8f20ff3d54bmr366668b3a.14.1797479828068;
        Wed, 16 Dec 2026 19:57:08 -0800 (PST)
X-Received: by 2002:a05:6a00:988:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8f20ff3d54bmr366636b3a.14.1797479827599;
        Wed, 16 Dec 2026 19:57:07 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:10 +0530
Subject: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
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
Message-Id: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX4Dwuu3f5HMUH
 oocbbXQDjvoHpYVRBuB2BPmrv0P4BJG5/BdnOuKJ6usFRte/C+Z+X/GObxLm05H087aljXBgYEm
 iHnfA59RKPywzMVR/GGF1ZQGwRUSlKVBnawfIh6Sgpb7fR4e/K3fOsIENOrtXcTjYKhnoN4Ny6P
 BYtLBEKQHKvBT0V9bE6ExWtQBasLB0zg3N1jZ0vLB4oVAL/LjN/7mGlMX5MnbPSIRUH11d5C7au
 uV9Y67XdkgXa+hghydqRa1SNVmrczG3zSvmzBxDBvCkJPXk615tyzexMDGl9Mv6berrUJYmkQq5
 GrgrE0AKgDcgDxVJNGe/8vq3qbRbGJoWcNKKhjFOnz9bVsWxH0CCoHGwf7FK+Cbdv7DJ7xtYM4M
 /Rcwd4dFd0lHTmyFr3Y1CimutSThImYdquFu4R9gZGQWemXOilTi+IyoypWrQAiaiGPG6fnGSW3
 RStGb15kj3iMkduI3WA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX4OXhpiTogqdt
 NDi1ihmwSbUYQf0ZfUPvaRQWCn09KwKZw7vfmL3L4ROgQFo7U2hy7dotM/C2VpNgRxwbba0Ze5k
 QoGr+0G2PJllpNyC24CBYdpm9+0tZrg=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b235d94 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=JNwPRTsG3bbizOLTzEAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 2tPjSlnop2eEGzdAtk7IwhRN7ME0GLdE
X-Proofpoint-GUID: 2tPjSlnop2eEGzdAtk7IwhRN7ME0GLdE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The graphics GX power domain controller on the Qualcomm Seca SoC is
register compatible with the Kaanapali GX power domain controller and
exposes only the GX GDSC, with no SoC-specific differences. Add the
Seca compatible to the match table so the shared driver binds to it.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/gxclkctl-kaanapali.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxclkctl-kaanapali.c
index 8b71dc66ebbd6d1b5fc238cce28dc0fc109bcb9d..6d9813ccdedb791c1737ff035855b1bbf029bf91 100644
--- a/drivers/clk/qcom/gxclkctl-kaanapali.c
+++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
@@ -55,6 +55,7 @@ static const struct of_device_id gx_clkctl_kaanapali_match_table[] = {
 	{ .compatible = "qcom,glymur-gxclkctl" },
 	{ .compatible = "qcom,kaanapali-gxclkctl" },
 	{ .compatible = "qcom,milos-gxclkctl" },
+	{ .compatible = "qcom,seca-gxclkctl" },
 	{ .compatible = "qcom,sm8750-gxclkctl" },
 	{ }
 };

-- 
2.34.1

