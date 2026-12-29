Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529878;
	b=LwjvIm8ntxBO3hX3MmhJ+atZwQsh2gCZbgUhhGo+qCAJVKVNMo5lpfuQtZlODjWRv8tJ
	 MVqywoqgRirCjKVHCwjzFiqngdv7ty8ooLMOELIIvzA11QhvE74m3S5YaxaWTsG9p7ErK
	 +bnZvSj5/tXbBH2abyYJXXa0S9/pwDpSQb3fkViiirLJ38aNcOidpS0GthyiO/b4XTl2b
	 5Z/1FDkNXVtD3UrLyYrXvK/7HfVdEUmlgmV6MIQ0sNnNiWNJJ+S4Vp0lJfDtEi+0u6gj0
	 JDJAweh3E3f3unF81OQXwMOm1lPDVkD7uUJD2zBw1MxaUoFdjI61vvXR+Qj6y1SgOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
	b=4uA4xstOPvf9BNTcOL0MwvDZ5UAIrX14IOrwSMGD/SxNULabrnOd3hvlN1EeRjlj/SN/
	 FnMcE3Q8+VtFIPV802U9ijCRLdXimkmotOVcQGzS/PuhBBJpSjiSti8NG9IOkr9xY8ldT
	 XpRNZp0HfR1mUbn1D+SUwBAQdeIzfprBmGQ4IpimTRz5ucddlJ9Hj4EyCGieF7zbH3kTf
	 RKIjWzJxgFuh+M/6b2+cSmqbwrJ96D56A6prbjzSe8GftJ2PR1e/85bv5z953+VHrOj7D
	 qLjID5G+bRoCdMgkdppW5zuaNRPe/CAGCM+dw6+5aHmJ3DuBmml4HnaOhFheFJPZtpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esJLCedU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYEqRfZ6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A617606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A617606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esJLCedU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYEqRfZ6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mAZb1884973
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE
	5CpNJ+VA=; b=esJLCedUYpSToet9Y468Z3C33RYDtxmgzAoOkqMtcalYoRbAQdk
	qp8z21PJfW9HaHNxfS1PKiPe26Bc8ln4xkjzPS9E+anx2ZcGav/KdJkBDiM/kf5i
	C7w3Be9ujMydSEGCC2tOVDGHz7L1u40DZEe7YQcGSDrSC842FQyFHe3fkKc69xg5
	+I0XBjO+sywXbFn5hzpECoiFlIdHLkN81ZR5WqkgV0tRA+3xwW+rD0CgdekX2Qe0
	7JtmvSVz6bjM5J3wIYg7AlawTurqqWjmfZWReMyYEImgohjyeBaCgjvPW1zN+u/w
	bxbII3QjlUNUbyOWgalaYTagfR+6CIF1iNw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qhhpb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:37:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so7351363eec.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798529876; x=1799134676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
        b=PYEqRfZ6R9Q+tXhKqIsaWUWnzxBLrZ9Lb9BUjtNyLDX7zJMPP/D+hlHKYsMhlmy8nU
         MtGfp2EivaysEJoPP2uwI9jlCztZej/jgV2FjJgvEyHy3oSpGcCrJGpJI1mdTL0//Zaf
         +ch3Wa2xxqr88CBDWdmwQOsmc3wPd61y/s0RS2+YnHkZ4NgCL1DlDDZKuACoA8agppUB
         AiHdFbONfeH9EEtEVUHERcRVlmT0JewRLfIk285rHWP48cNlMmV50gvVlgiDF5FvEJg9
         CXBhisrf6MG2o2mr7cdZhTi4vOVUcrP8Jm7EbG2AdRftGXRBTG8lQ4NjXZbLl2C/x4Kx
         +Qvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529876; x=1799134676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
        b=tTInDI3GWwK904PJjTmcCKgX116FlMOIsj4WNGaasAAP8oXUb5hTro0JhDJjQHavAs
         FqwdXawVAQBM2fBz91eUJthtJGL7AI1s/LAoiLDBxCnbj3/bdUkj0qZIJHzdj6a/Oxw4
         rIUX/qz3PxXr7PyVSKv5gHpxDd1SvE3PB75x3VYwuAhCqHB5z0nHvg5/pD1qTFBcTF26
         JHNvIFW/KWSUowfwanehyCnnNtiAuWf6/kaZsFPwLVWW5dXJxwCXvjBRyQYv4r24kGlZ
         rRjS14UZjupJG1pa5yfaNHAllH3+n5qeKbtF7vODrb6k0H2AI8QbU+o5lqRN+fomQOgC
         M7jw==
X-Forwarded-Encrypted: i=1; AL+hErHVt+68JwY2sRS0AyJi2tmsc/VpeyOU9iZ6x9PXDlCuE5cG7smCf8fnVxnY3mYUF82wMLnjkO1Xx6Ns@vger.kernel.org
X-Gm-Message-State: AB4q+uHyj0st4RG+A/EDMCMixidoefMSTX2f2E1jtSMxy09eC3qCIBZr
	KKY9J1grrRFMDFmiXrJhG2dyEH3I4DnVCxWryqesRIOWshTLgnKlKvxhjwNQ4WX4fzBiIbUf9iI
	GZ2IytxVkjNXSljkvgsR6T8nvJ8dYxK0rpZkLjb0M7HAFCX7CB/lq0ox0/8rHz3cJ
X-Gm-Gg: AZFdTZdOuTpS9FMbwhcJmRiJQHh1a45dDFqMn0+/PYaDxSfb3d10uiMUXFweMo7WxS8
	r/G7hyjQ5Csj2qVsOoG+0Km7HgSRNKANXyKT8xZNCWgzKtuYsnQH/d/AM69jciZo28CNL+6L0RP
	zNRobSGX951mMkE9V2E/IKA4phRUvL5qCe3FOUTM2J+0KyKEVNrt08TY0yvHD/1C3wskphpm2Dn
	mo4PrFSIN+HeLKok52u0pOaTmXdkrtl8kty0N7jOalJLcQIOlpR/QmSOb1spn84VDBiSWWLXUZC
	ogYAJaLaCkXhP9mdnHFQmyVmSV6GAFaMu147kCPNwyEBap0K0E+WRZTiKOhLIR7dQI/NDvvBXZ+
	cVvtutcEEL0hDU8LnkGaNlQJiQaZwKztEKYZpw0AUEv6WrBZnNnYNKMTDSBIlvQinHq4DhXk1hp
	5sezNjHrQbyqfg
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr31038847eec.26.1798529875701;
        Mon, 28 Dec 2026 23:37:55 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr31038812eec.26.1798529875064;
        Mon, 28 Dec 2026 23:37:55 -0800 (PST)
Received: from hu-akakum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm98839025c88.8.2026.12.28.23.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:37:54 -0800 (PST)
From: Akash Kumar <akash.kumar@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH] usb: gadget: uvc: expose frame-based buffer size
Date: Tue, 29 Dec 2026 13:07:35 +0530
Message-ID: <20261229073748.821892-1-akash.kumar@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b336354 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=UBqoR1f4FFtwBOWDHVsA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 4YlbZ0_UwL8reXUK9OkkRROvH4Rl6_Tk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX69FfVSqPsUn+
 LO/qaNnzrId5NBEL0rTwqmdDR5WcB/WmkMLa9QH+rj04ZOcb7DvxfZe3LZCO/BIlM22xFksc58B
 NqA1nurlQTL4b5eh2P4x43Nz9Nl4TUnbwPFE1sJKzPSN7OdiX28qFKsWemPDJH+DQrMXhlJ6CR+
 gtH6TgPRbLH1y9+r40nMOVY0sX1UCfvjFxqulCXx5WvcyD2/BIwq7eFuC4AR4xrZzsPhK88qHsa
 wBH/HXccVAP1AxogwYF7oe10lwt6aocSD32gL6IpfgPyui6CIcQ1EsPGqfwn92a67XrGB61gcM1
 TasuuAtxQGz8CRZlG2F+PBQWh6v1oFGs66h8yzwrgW2H829AX+BANnsw/oYwm6E3bfofxEHweX9
 W4o1uP0dXiCJgtxZGIrH/U+hMFAeY/Hm77jlC8Nk1Qm5OwkGjYl9KI5kjkq99lvITDwpuzwLRF5
 T7avja4EkbKSb4WlYPA==
X-Proofpoint-GUID: 4YlbZ0_UwL8reXUK9OkkRROvH4Rl6_Tk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX3fzf+OHHhKxy
 GGxlJgWYRtVaKtjmIzj2qeardnkxa38zTwMed54lbCrZ2vcLl0zc7D4MjvLqnmrNc3kQwnwuumv
 zR3XAbYqRtEntpjPpat4ZeFCoGFfuTE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290030

- Issue: The frame-based configfs group omits the existing
  dwMaxVideoFrameBufferSize attribute. The platform usb scripts cannot
  configure 4K framebased formats(eg. H.264).
  The kernel keeps its 460800-byte default, and userspace applications
  rejects larger encoded frames.
- Solution: Add the existing frame-buffer-size attribute to the
  frame-based attribute list. No new ABI or store handler is
  introduced.

Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
---
 drivers/usb/gadget/function/uvc_configfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770..86eea062a704 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -2022,6 +2022,7 @@ static const struct configfs_attribute *const uvcg_frame_attrs2[] = {
 	&uvcg_frame_attr_w_height,
 	&uvcg_frame_attr_dw_min_bit_rate,
 	&uvcg_frame_attr_dw_max_bit_rate,
+	&uvcg_frame_attr_dw_max_video_frame_buffer_size,
 	&uvcg_frame_attr_dw_default_frame_interval,
 	&uvcg_frame_attr_dw_frame_interval,
 	&uvcg_frame_attr_dw_bytes_perline,
-- 
2.43.0

