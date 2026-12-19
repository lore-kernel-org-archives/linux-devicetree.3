Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644111;
	b=QKq62aXI69DzY3V+WpBaVn+ELOJJPIVRi6APu17H7fFXTtPp3vuYsoqvY4hvXskWheKX
	 JxfiIvGsd9sU8OmUeNyz+P265tsuodkr6uyVrlOFXcRrkHTKl0ZKI1LuEFG23m/KURt8V
	 hQkH8VD/sFiVC9+20/UkNb7EGHIoFFjJXEButWibTbI+SW1sYGB4SfqfK1MatJQ6ruPn6
	 UmMMHdCcNSpAVQSgBYYqcmD6O8mIqRrLOfhkhdzMT/HjoneG7fSld8Su0m+veSKtH+NNi
	 NflN+I3vH3nELS00k2KwlU8pReCwQ8ld4EO9niHqqF+uQ1ZO9cWr9vcRVA29TXf9R5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
	b=kxVVOg5LFpLWhzZ0EN/r5fwpBTbdFakgvBaow+UaUwEd1ws60XYgDP066vsd6I6kosdc
	 WZG1eCnpCW85pvIWeue+IG0ByAR5nKZChca6PIqcZUfn5FUZK8zU9MPYsEKgzogEzhlIc
	 SnHQ1MplKvVBLc0ri5fi6JRwaddQwnIsb1tih3lFMShGz1I82cMCw85XtOCQvonYIXolz
	 FIz3n4dA7yyZDPTjGu3XBFBzllTdCEXcGSndeKxYCY7USmTgQs3b/9aWB51wuPWDT8Xuw
	 33Kx5EF1w0RORRgCeiuP+p15MNOP4is1MoUugJpRbkF1OeynDfso7ytl/m5o3o8fAgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f9n13PP/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFAF606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFAF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f9n13PP/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0JbRc1308966
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=; b=kgM54eVptU+/TcOS
	P7lKmlH6kV68mZNPNoupnDLGbwKj3Dcb8RBLKcv32GxVJoLUdP1OFZdkFkydNUX6
	OzmLAA0Vgl65HNY7xcD4y8IxtrKzn6lvIWMrx/UPevaL1QQy+9vnlxUipZzLEpsh
	fAPnlB3E3vQTfGkmh3pZs41Bbtc2BVcnaFlI4fDVUIBJV3A2I3bwtxAFpaV0vC2u
	DzaADMYuYF7TLl+yDMsIoYgI74sk/2J2MTPz8rpntwUX/C32nkv7rIbzN2YUXcg/
	XH8VmUc9Ok0F4fimT2FgXqjh7rah+Q3jOL0lsNDSpW1zdgQ1+R0DYyJvEWc7Ev9d
	zMbvKw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr586-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f56acfa90eso14883405ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644109; x=1798248909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=f9n13PP/BVohsDgQ1ibEIOMMKwdpfxoWXiNj1os75HWJpqlpQrHcIBHSneU7CjCfL2
         YyXWwMBZnBO+xH/I39K+9/OY4yge92xfxoLEq3aqS48PIEjzSz9pDgkAaGbvzTJXiiH5
         CVqcScXUTNFD2BuoYiEleC4u3kwrDpaPMXjLr/syWlG3BS9RCSOoDvFkNqWZbJS0/TYa
         IArPQqHvpRZrv53z2M8OQ6pUP3ciHZgSfY48fxj9MP/bUxoFwoA9LXU0e9bV2kjT2FfT
         fy+X8dJMRrnXafkwUKZ+Zfj20Pus/EIhmZt0w/B1rC/R/hyO3t0B5K+EKu1AcX5IcmCX
         jgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644109; x=1798248909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=xXbAaJsBm2VRkMrqvo+jOuZh/0hPJf9OWndc6Cwikr3RjVLvad7xbvTOi319iOSun0
         TGMkZLhNsBWy4VAWimJQHWj7gtdK0u/qi3FUTi83AYFYwCyFOTqFzw4l1lpUzeZ1jpRV
         BRXl+SfkPFFZzlHWljoyBM3OxMzxQwItR1Q4uVV2gBf5HJXR5K7kDZjbvgYuv2s5OWFE
         yHhWThnh0oqx+RJKW7Zp32j77bd1v7mpuHrptGVJUDT0Z35Vcv5RbO6OWfy+tqSphdie
         KqqfWmxPsh3XglA6DdbZ//ubd8Qd9oG1/d5LKTXEbWvr2yxP1ODpe3qg6oZLiVdXzzU6
         dkpA==
X-Forwarded-Encrypted: i=1; AL+hErGFB38sUDr2gELXGB3zlD8iZMywu4sL3SHb125MkzMAl+YN5dlB/kLjdBQ1ORdyzhM7I8d86vrMkkmB@vger.kernel.org
X-Gm-Message-State: AB4q+uFVA/vvH4zQrZZuSJBPhgRCY4lIPQWKm1Fci5pzf8wz0l5i2F9i
	QgSGgShjjF+LuhS9knHPWykSWcxlmRWS2Hv6whVxbgsj5uFyguJjy/hpqNccM/s9FqC/c1hdHSg
	uFcA0BwcKmIWWDeCeWCYF4pgJwTMUFK2p8kc8TbGnW8E5BAErfbrMUw+8mn4Nbfjl
X-Gm-Gg: AZFdTZcYlaDsz4cVYFS/4XkLZjqeuLCG9vX5AbUVE/OrO4fsn8HA7UZK3z+yi2pHiaF
	v4+QCBUU9DCTMqEYE2x/Bf8fDEiWZhcBXJd3z+OPMPkaWfJmk8VkZ8fqENHfJbo1D8gVNy1USR5
	5+gJ+7uqQ/sb1LxJCJon6PKCe+7vOpR5py2UTeyfq8lvqEkeeQ2Nskye0dylOIyIBTWmE2BePQ0
	/loDl7O0DaC3pTnBZewY0BHoi54fqsmM/4ilF+hy2L1WGzHeyB0LDd7L9nZGNj3wMr8gM+9HRBV
	AZHz5uwCI5iZRs4mvI8TyPb2rOx/VNXxq15bbuu0PaONpu1honVlrkji/jkiGcABop2NTzOtnNP
	Sop60X26o2TNRDwCa3/dzGZhB1ILdCV45vEKG9nbbuayR+BBKLb96tABNif8C8BPWtOOaRBb+gz
	AI05OiDrX+joPn75TiT+Q=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161265a91.3.1797644109356;
        Fri, 18 Dec 2026 17:35:09 -0800 (PST)
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161229a91.3.1797644108884;
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:39 +0530
Subject: [PATCH v2 03/13] PCI: dwc: Export
 dw_pcie_ep_raise_msix_irq_doorbell()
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
Message-Id: <20261219-nord_ep-v2-3-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=940;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=t0V/J1Gi50dkKHuPcfjC3HnGBRXFsxAOUWmHoFp+cn8=;
 b=CQO94Q5ulbNwsHYra63efVIT4DIJ+LkSnSUVLv6h9AEaTETiNBy6H4tnPBcyVqo070K0h4MJz
 w+BsozOoIsFC6rtEGnBuMgmP8nDib0RcDf8x4CKpt03BX0hMp0MAMSP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25df4e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=sWPuQUKRFby7b3gGRUgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 9Q2Z2BHNEVWnygvILJpTfSKq5RK25o8t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX8s2mDtN1Ph8k
 e5aOuAgU8LZSMLEdxKjuh1DorJ+dusBhh9eTtMfEYlKHI8mePMkNhag4KejCT+oFjledhEuGjH7
 G+0SitLukKKrUQSIXlKXOxMrhwP6iPWt/iDwg1XgQPzyL1Tawd+bzqtRlPj4ugK6gDIVvcffDBr
 GBwkIx39fzL4oVkANoITAAxjXd0MzThgrNnQM1mU5xZ0Wg7a8KIVRi16jB/lx0jxnLJBIHDNBL7
 QMHdCqb0hSAMRN7PLvymAZXi5GSUAhgZL8W85vNAPCz0RUnBih955Dpg5bh51yXL53QJEVZCfZ1
 ++KF/sqk5i+PidkeLysXBJn00drzvVSdJQTPe+kntsxVp7ykh+dIksM5nSScCcydeOMp6hmoXca
 qlfX7igxuPV7NzUPjf4lcitAMI8OksuUpR3YqAAL/OPKD3e54RAyiGIEuNH9XWQQtrMeqGn7QNB
 ZA83IOPdkpMxSQoOJ9A==
X-Proofpoint-ORIG-GUID: 9Q2Z2BHNEVWnygvILJpTfSKq5RK25o8t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXx+cgS9MvwO5U
 nLXitB4jnjfvjFOIo2b7foVddZBWa9vEoWzh61QOCUUNYTE8ez9WQ+bzBykhGYhHPB3+fity1rD
 2ah77uDVliH4a/1wkq8Hv4ezulxY8PY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

dw_pcie_ep_raise_msix_irq_doorbell() lets glue drivers raise MSI-X
interrupts via the doorbell. Export it so controller drivers built as
modules (such as pcie-qcom-ep) can call it, matching the other exported
dw_pcie_ep_raise_*_irq() helpers.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index cf7082b6a32e..7b5789a02ec7 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -1095,6 +1095,7 @@ int dw_pcie_ep_raise_msix_irq_doorbell(struct dw_pcie_ep *ep, u8 func_no,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(dw_pcie_ep_raise_msix_irq_doorbell);
 
 /**
  * dw_pcie_ep_raise_msix_irq - Raise MSI-X to the host

-- 
2.34.1

