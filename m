Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644099;
	b=JLH2o20r2sdFRPQBFFCQkzHBrJJFYyfESbrg0bvUGEaalciRTvreAvNOUoaMFPjgxymJ
	 odqcF1/NUez2FiPFUvgGOY61kw/qjZAzv0NzXc3AgqaVLxPxcuoncSZ4+jupo0jt6Ac/U
	 31MG/y7IWpftThkbTrFvDaTywtxBV7Ej2ZQhvg0xoiQq6+41kxYuvG+17sqOzA4Os12lv
	 LW07KhriGQ7Fz/akAKZRnfefZj8qeg9jmefiNaGv0/+kv2P3VtUWgxA1As9fU9vE48THs
	 s17WSy0TRWauNT3DTKazY5gMT8epHt1P8lgaeqfF26znunopnNw+Tg1jzmlqWoi343A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644099;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
	b=IDlRtfaQyG9cpv+Al0tVph8QkcOQ4r1ggyMpJqNMSJ1mhbkBiBHsvIBUcMwJtHsg44qA
	 G2xLNKkhrcmVakL7RwVBZX6Zf5Z1tUipm7s+6RTaZleCDrjpJJASHPtpDdYi5fiOLNNhA
	 8Fa51jM4COzBLBebFvMr3K4NDMsHv+fWLvfEGWL91mZuqV8SfLWfpa1xXQ61oGzWt1GSc
	 oYXNjf12mrqGhpksv1NYnceGNj4ez2SJKkqy6o1RfhsaN0j/ubxso0zi+8Zvzi0+hVyHJ
	 G0M35w2T1eAv1i645lk9gSjn/iQ04u/ttJMEE/YyURT5pNhmyzoImnRgKxR/5aSpZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V/toplMB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQi3n15Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A42606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A42606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/toplMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQi3n15Z
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRGr0637994
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=; b=V/toplMBMsjiwxtY
	JaoO+Ll0ndHCS4MFkQsBjcRMOq9jHMO58MXXHonOH2yWqnaKUB3p9n2W1l54NV5s
	7KK/BVQqld27dcRqtvSBW7bRrYbryCSAHQRB7O16mN9tOvyo77D/CKvHWoJurF3V
	e12nlz6JSNrjrkptMeKEmKz3WG+jt7p2qg2u5AdcuKP4mHVAJBIHpmLR4swLXfSt
	Xc2CWGM6epoEGFetBXBMr+macUWmG74y8s602If6T9o0aK+ohlvaj8so2c6CmUnS
	ATJOeq14cxUZxJDp38a++Oqy0zMg9uYxKH326BV1WpBb2u3eNTmue5Z6XZYzu2yp
	iYLfOA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk715-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:34:57 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso791755a12.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644096; x=1798248896; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=cQi3n15Z2I8l0+8IB4IHvM3BvtMUlWdmupJs/GwkMFtSHXQt+Iu09bC/n/LrzToBZ0
         QX5d6/GG41Ycoozh82CajN/oKZ+MpyNsfqEwOEk35QNT7h951PZgyzc2bGoeyHDrE/FI
         U5j9hE76/TQlBAUNdRKv5R8Oq/Vau71zht7Rw7IWDurjlXPA4/Iz4UWIhttID5x15uLC
         3PS5ULeNvYM4weEvr4V5B1GDWCKNmMZ2WGbTNXI329el/Cea3sgg4BOZWJnVP6NhTyUr
         5YqXSh4/q3URRUJhYIl9qpcREt7QHAMgpGasfl9LkURLfaqgYuV514KvUsc/PqIyIOt5
         16aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644096; x=1798248896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=wd78Uaw+26AYx0OEanlgyUCYZC1SRxpjL9nWJv2dl0ZuiNgGbqLA02Ir62zElUC/cM
         e/K+2vm/5fbiq1XxLCOntvyNt/acydVaJIzgvLwptOGJY4hymGU0pa6NUiRpdsp9m4OK
         SImaIgK5w1oSkFyG7i5r0J5N4L0uvQMKd8dJe6BPdP+xRi9VPGtSFFjr9TCSGnISqU1n
         t+rOBs4xbv1UpXvoctpECKIhj9q+TzK6mhKrqStksifrqUKPmKD2QwiPeDi+bHNgSOH4
         iEH25NN4xD2YViUTwl82c0D8xR3+yFm+UdU/U6U0PaKJ401cTUDb0acQEdNeekjrnos/
         LzJQ==
X-Forwarded-Encrypted: i=1; AL+hErGdzpKwduOXZZPosLe9VaHcSudqRd57OkexWCEdEKc2X9zTljQaIOEa2t/pjPX2YMtKRfhRtlMPUI/g@vger.kernel.org
X-Gm-Message-State: AB4q+uHJZHwy4eIy/B8rLqe6oQ2tSHB7DhCibFv+eI1bbJC0sZ0nQRWw
	BxkO03yW6LZ9aVpQq5RKdVjFRTPaTerruLy0WKb9Glimt3lDO/0FCF5INqkIFSufsre+42x5bIn
	Qx1Vs3Z1+6lYhrp+/A9+mXULE0ZSP+dafiBwvyPjXTEQ7e8mARHdPDWZEGOGxdYSb
X-Gm-Gg: AZFdTZdczwoMnTj0AFU59Jj/k1otIZKWU69ZoTKo1u0lz2lYxiFqXSCZ06qf8y8Skxm
	9iRVomfR85KOtAMmlhkoNErpj7Q6oWvhnfOc9V9yVV8l8HIoaAifmbosRPhoYDP52UuLvp8JIEg
	xmrKT1orkng81Jqi0MRXmkUtYYty+oqL3QyQyN4THVTjdna3IFZEq4FpbkJnSFHNczSvlA3hl03
	GBUERzkW5qiQbBMPu/PRYAXEC54vCZqfchojTozJqy3uUALlBoHYv0TSwvZaIeDif7SbHp6kN/G
	fFiW9GL6RGyFTDewJM66Ni3Z17ZyxvvZ/a/MF58oovOrpNaSEI+VzvH6GpQ7meFWFDmXwWlLs6z
	QbrQAaGptCs1YIn9wfpob1jr0vhe5goQlPQ7/jW3l/m+tPeL8ThdBSqEEVw8c6FYO1rcvy5JQup
	BvWEXrcPQu8X9Rq8er3gM=
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355593637.6.1797644096199;
        Fri, 18 Dec 2026 17:34:56 -0800 (PST)
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355561637.6.1797644095713;
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:37 +0530
Subject: [PATCH v2 01/13] PCI: epf-mhi: Pass the actual number of MSI
 vectors to pci_epc_set_msi()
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
Message-Id: <20261219-nord_ep-v2-1-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1197;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=oqDwSMQgr6AK+bPqccG67m4h0phy0oFpUoXOdOLOI6s=;
 b=H8ryA54Xl6yScK0eQMj+XpXnlDd5LfEPj6y2feT6SCSiLVz20GM/RkvJXpbbKwpVBpuGh+MuC
 tSDSDZinQzhB5oYm0GvlwdkY8z1wzSyMUldr7oB8qqnBPP6xc2+lWfe
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: hiR7HiU0F5U6ruel1WDP9K0ConvaoCCo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXxpw73+zFNlu0
 rtI6eYzq7kXaJVkZrkPL0YuKgT8avoHj9mvWH6831EIcUN2HRkAjQtWHt4WZLjdTXRdKjEr32rI
 cGujBHI1F2yRytJHkvq6CcNAzeLC11qK6q1je6dkXw9kORMT6Lwwc37srExW1AhWO51K4Nl0chs
 HVXtDKyZpVu0CaxcMQSD8kKLIxeuHVRdEUI5o4tamfvAmkvbNfMfL4oTIlHBW4lLBugyW6zB6nj
 bUK2848pPUv1eQZVNWVQuK14CNucxcdC9UI0ls5FD6DEkcyrslTyJnm2zSMFkUpKHKFe0A43ttD
 TsAgWOzgwlQk5eBlT6dFo7t0qyP/u7vzoJdAnCbtiQhVQbG7xcXJ37L0TxB0fkbm5sJOz3fUNJX
 RykjBO2j08RxrTgpAzIETJr+kz5NC5G+TrtqatRvCiYdDQQAf9oXOonOYeqEvydY31+negMeuiO
 lX5RrAq4T+Z50ZFrrFQ==
X-Proofpoint-ORIG-GUID: hiR7HiU0F5U6ruel1WDP9K0ConvaoCCo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXzbPZVReDFGHN
 QTnDgCMLDrbeVMljLyoL7w+w5V0muDEJ+ZxAQ10Da5peKCSI2kqJvzRr4CPxXXIfvao3DouIOWe
 OLAOQ6UZXCO86shBVy/UjCDVXR6gYS4=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25df41 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

pci_epc_set_msi() takes the number of MSI interrupts to allocate, which
the controller driver encodes into the Multiple Message Capable field.
The MHI function driver instead passes order_base_2(info->msi_count),
i.e. an already-encoded value, so for msi_count = 32 the controller
advertises only 8 MSI vectors.

Pass info->msi_count directly.

Fixes: 1bf5f25324f7 ("PCI: endpoint: Add PCI Endpoint function driver for MHI bus")
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index a633e47edf2f..52cfffcfd5ca 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -730,7 +730,7 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 	}
 
 	ret = pci_epc_set_msi(epc, epf->func_no, epf->vfunc_no,
-			      order_base_2(info->msi_count));
+			      info->msi_count);
 	if (ret) {
 		dev_err(dev, "Failed to set MSI configuration: %d\n", ret);
 		return ret;

-- 
2.34.1

