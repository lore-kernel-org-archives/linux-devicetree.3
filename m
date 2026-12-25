Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211797;
	b=MtQQ+f2cnUZ6vYS1pNGKHl7JUzBXJGtc6owkzF/Vn11g8L/M+bsgJ/CuPmjeIgOMm4Sb
	 XTz5BKYwk65SYiEkJ7hHFXpRQ99sVx7HMkdkL0OcVhNk1RLq2dFQpR4DAm9+Du2uQdDUq
	 wpxGpvIXVYrKQWokh01VxwUcU96da93nVS+m1HwbkVkhcZ2HEwtbuHM9EMrC/9x/cPuoR
	 JxVv+ExviznXp7H6KKVM13Rrh+1d9DBz1hrBQMoYwZdSKnZaI0cy9fKTsusnvrFUlf/Bo
	 ntydgXQ88E94dSJCCTWgClefeeXlHU8TpQOESS6nf6ltca5YON2r2lVBRdK9i31CkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
	b=BL8AZINGtkW1DtwZg0S1GhLAtDOPQ93TwksojrK43cXMgkQPTSkuDf/18HLA85J5FbWo
	 l3v04CHDdie34Ex/SUTGgM3V/KMx10CvAoraUDj1iU7Eqd+Y/i6wdra3m60SLriwIK5rQ
	 LWf1mFP021Kbfi6ty77bHqi7LiGEsVDBwOzRSIHwAqLm7C+Kt0OKGnDf+ZX4Lh8jKj4MY
	 QDw5+QIIsu/J2Z9dHHDXHhiUwHhpJtsp7Sn5f95W7mZqMcgEplD34LWKbu/e4WANgDhia
	 sddr4oOaMWM3eZcGwkMTCGBvWaS/aaWwJiiIVD3yDoRbdBpWfCvFWbwrdCkZFXjgZog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcFsgpnM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy3YgvOM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547DB606A324
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547DB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcFsgpnM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy3YgvOM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAuSF3138547
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=; b=pcFsgpnMuDVDwcBA
	CRz6Y2JXziUQX+4lgpMNNkUdI96865d/ep9Q6agZGabia/vNpzizd3wjJDKj+8rX
	pNhklvKgxVwL5Ieyj11b4EnljwEbHAwoN/IadQau6tlD/wRPFeWjVRsZHKY2DnAm
	bYSOrViYgJNogG/CvyOSaJ8X6THwsjRESb+2tusQ/MhfWVdGbw6Y7Gb60Tj1iGlB
	ZLBmnCx/x4yDL7rYillHSsuFskqJWDFsVa/xbYd6W88Uvux0GwcBvLTksd79zauM
	FpndN5q1UNWgsnCKRx60iI2eHGXTeqAaSclynY+T7VlMaulffk9WV/8kS9Q8CiT4
	NWB6Qw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfjb7b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa7b42477so6198279eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211796; x=1798816596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
        b=Dy3YgvOMbdGAFXFnRNZdqVn4/QnuBN437FsUfLzoUL7A+RAtqeAv4khrG6Qgr2vR12
         vwsiyMJuoiXJQCRi/g2aJceF5gmDlJ01M12ix9AFP7Y3aAkGuk3YtIofkBwTyerAi9lS
         8B1amG4XetajrE+UftGR6W+X7fK+Mi5dgKjYpI23aMAIUwjc3EhfIjcGL7hfYPGNxNFm
         nZSRzVyC2/6yJGLpsw+YNIjklkiE3S05dLQfOUznaydg1UgoqeUanywg7yB7HXAA/Rtg
         U60Lu41HqXyJn6sKKZ96ikPvJrNIj4J9VjPLy9UalJHKgTXFV0Hb79dk6HCUNo32Y0Zz
         Hiww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211796; x=1798816596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
        b=MCllJRERa8eruvGYo1KIUcrAFPGq3paASfh3HgI1aythFFr680TTeycQHcPH4qDuli
         /Oa+rB7gxG6+Xs/oXU/eCcHAQQQcIyeZ7SdqG3nM3g+7Wz9KVOwmJ+jqs9ZgKHQViL7R
         bsyI4smijC9f3ABMcptrn7pIymMGQ/yUwdbE+cmcx7u2KnXHagl9ApNo7hjhQrHjVMFG
         FaAyWkfH2dMvQ+09y/2zXG+fzQ0Lm0CUdMr3ClemiofcKsl55GIsXL6ENyYoh6pbB1Ya
         CmiGkEwVcfUQm+1L8IugIXJxKOl/jAUz8Sp0gqZqOB4u4LKb4qGxcCCEZV2tFEtysYIo
         9Mbw==
X-Forwarded-Encrypted: i=1; AL+hErFueIs+bM3G9pwdhtdYluufwrRVJJRfofBRSyaoskgza1MMLiqiYVk3fKKRvshXKBAFif9jbLJ5Sd8Q@vger.kernel.org
X-Gm-Message-State: AB4q+uHe3sPmGx9QzXooAD0Dq8/+31dE+JJtn6nSvWWbkv90xbV/4qRB
	PSUBlSAjQ6q4K+u/NuVL1EcfzW0taWrUDpLwC0t64S53jANtmnSWwztx/USenJpPVt6iffQYUc7
	V0qoGMfxeJF+7dSiSBowLarmFMjQ47aIw2pvzPjmGhZvauc4mLMADL+XZamJs28EAdtpjrpDp7y
	s=
X-Gm-Gg: AZFdTZc/sleopGv6WfOq7lzYm9jvD19M9etvYOidCZAX31kisUDpU2eq+aEniq2BSfF
	zCmM5jRK6v50K+weKQvaKWxbHuVMWcDzCoJzkUB48V9oN5ucyRu+l6MMixynqRObV2usj7ELsZf
	P4mxPoQ8suHikPidPO9wtMHEz2uV3bsivHwvpHf2vFje9jnHJt8Mmsfx8CZjDNFWxg3jKp3Ud81
	ceAQeC14pRiu1A+iG+Hoe+s4Rckn4aidz9OeeONMN0TvwRSu2G2DwLYFD/knQ9WrDi5wUFX3kqL
	JSwkxoaDolwSakIyOJP72utwTdlw9+eqz5qHzZhK9GPOsZfWUIqDA7pHcZefKYih8EMWLEOClSZ
	sihs1qJEIxhS6nBSPxAapRpz4PS1jNgbEtuNIURfUqjTAnYero/GfeSSBB/2C4iT+QQIyyZPpnx
	f84EvP6LShKlx9844=
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr17822994eec.5.1798211795533;
        Fri, 25 Dec 2026 07:16:35 -0800 (PST)
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr17822955eec.5.1798211794850;
        Fri, 25 Dec 2026 07:16:34 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:34 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:16:21 +0800
Subject: [PATCH v6 2/2] Bluetooth: qca: add QCA6595 support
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
Message-Id: <20261225-qca6595-bt-support-v6-2-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=6782;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=ilvv5aVqswIz2DDs8gbD3mk/Uh5TwCZs+LdU5gRNF3s=;
 b=PZ6Bl7pGtuzcSI3JJqdG4DMsKv/UCRe4J8uuHsyZPVEXUhJIYh5dGCCRWZXDcKWF5dIV9YBYc
 BcH77Ccte+wAOF1MLAS8ls66Evox5PE503F1zgdyIoehTq8AcRxr8RJ
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX7eKgSjcwiKhI
 rlWyas2E9ufJNqlyGD9o9xNONKh6aoVCKPsEPfsAHS5z8N48p61234MDuqHgKtDyWQTylXCz0O3
 YgJXeBurjGtRwaqxt9npd//4sfjTeeY=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e88d4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: BJqs0-QKyLJXHdbVSwQudORAumfTw_X0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX92QAI11n/iMO
 Zx2AAFC0FA9GHfiNvEgRqm0Lla8YrsOqpJEXrOutIWM7FRSDU+YzeliUt7JyTZ+CPc1xRY6x247
 loAdqmaA2wJYggvutH7evyQfmZr2vjUwSm3R5rGhE7j/W12psKqxA3yu4RNeZuzGOaocTqlK2Vy
 MHnDgEZfEho3ob+cv35FHGkqhHOW9QQvk22BhfWxRN0CO2YHjDYpIJ/0VIM6laDcA1xZ+1nBOGb
 RWBuJ9cQ2Or2FmBt4dhULSskEz0JBmUs1arP4hzOmxPZvQAaseUeTwU9T06o6utMi+wQFHNxwC8
 2MTsGBjOajPbgjHlAgWbiRNwrcCpf7ita77cvwAnpoHV+y4/1XDlomQWyNqeyuiq7uagmxsKuYt
 6ScoBjbbMhtFmAUGzGGB5JZu3aamSajYOuAmbcHHq9dx4DQql9oImzn/HmKiXTipvDYzA02r0Ac
 9LbWSGHXiRRgnOk0VYg==
X-Proofpoint-ORIG-GUID: BJqs0-QKyLJXHdbVSwQudORAumfTw_X0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.

The firmware uses the "gn" prefix: gnbtfw for the patch binary and
gnnv for the NVM configuration. The chip advertises wideband speech
and valid LE states capabilities.

Also fix a whitespace error in qca_power_off().

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 drivers/bluetooth/btqca.c   | 15 +++++++++++++++
 drivers/bluetooth/btqca.h   |  1 +
 drivers/bluetooth/hci_qca.c | 23 ++++++++++++++++++++++-
 3 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
index 2b186de8f64d..b364ca9b2c96 100644
--- a/drivers/bluetooth/btqca.c
+++ b/drivers/bluetooth/btqca.c
@@ -793,6 +793,10 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htbtfw%02x.tlv", rom_ver);
 			break;
+		case QCA_QCA6595:
+			snprintf(config.fwname, sizeof(config.fwname),
+				 "qca/gnbtfw%02x.tlv", rom_ver);
+			break;
 		case QCA_WCN3950:
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/cmbtfw%02x.tlv", rom_ver);
@@ -886,6 +890,13 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htnv%02x.bin", rom_ver);
 			break;
+		case QCA_QCA6595:
+			qca_read_fw_board_id(hdev, &boardid);
+			qca_get_nvm_name_by_board(config.fwname,
+						  sizeof(config.fwname),
+						  "gnnv", soc_type, ver,
+						  rom_ver, boardid);
+			break;
 		case QCA_WCN3950:
 			if (le32_to_cpu(ver.soc_id) == QCA_WCN3950_SOC_ID_T)
 				variant = "t";
@@ -941,6 +952,9 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	}
 
 	switch (soc_type) {
+	case QCA_QCA6595:
+		/* Logging configured by NVM, not by an explicit HCI command from the driver */
+		break;
 	case QCA_QCA2066:
 	case QCA_QCA6390:
 	case QCA_WCN3950:
@@ -985,6 +999,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	case QCA_WCN3991:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		/* get fw build info */
diff --git a/drivers/bluetooth/btqca.h b/drivers/bluetooth/btqca.h
index 8f3c1b1c77b3..51acd279d582 100644
--- a/drivers/bluetooth/btqca.h
+++ b/drivers/bluetooth/btqca.h
@@ -155,6 +155,7 @@ enum qca_btsoc_type {
 	QCA_WCN3991,
 	QCA_QCA2066,
 	QCA_QCA6390,
+	QCA_QCA6595,
 	QCA_WCN6750,
 	QCA_WCN6855,
 	QCA_WCN7850,
diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 7b4a5ac4f473..e7406ed08bc9 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1389,6 +1389,7 @@ static int qca_set_baudrate(struct hci_dev *hdev, uint8_t baudrate)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		usleep_range(1000, 10000);
@@ -1477,6 +1478,7 @@ static int qca_check_speeds(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (!qca_get_speed(hu, QCA_INIT_SPEED) &&
@@ -1521,6 +1523,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, true);
@@ -1534,6 +1537,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			reinit_completion(&qca->drop_ev_comp);
@@ -1561,6 +1565,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, false);
@@ -1574,6 +1579,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			/* Wait for the controller to send the vendor event
@@ -1910,6 +1916,7 @@ static int qca_power_on(struct hci_dev *hdev)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		ret = qca_regulator_init(hu);
@@ -1991,6 +1998,10 @@ static int qca_setup(struct hci_uart *hu)
 		soc_name = "qca2066";
 		break;
 
+	case QCA_QCA6595:
+		soc_name = "qca6595";
+		break;
+
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2033,6 +2044,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (qcadev && qcadev->bdaddr_property_broken)
@@ -2067,6 +2079,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		break;
@@ -2166,6 +2179,12 @@ static const struct qca_device_data qca_soc_data_qca6390 __maybe_unused = {
 	.num_vregs = 0,
 };
 
+static const struct qca_device_data qca_soc_data_qca6595 __maybe_unused = {
+	.soc_type = QCA_QCA6595,
+	.num_vregs = 0,
+	.capabilities = QCA_CAP_WIDEBAND_SPEECH | QCA_CAP_VALID_LE_STATES,
+};
+
 static const struct qca_device_data qca_soc_data_wcn3950 __maybe_unused = {
 	.soc_type = QCA_WCN3950,
 	.vregs = (struct qca_vreg []) {
@@ -2329,7 +2348,7 @@ static void qca_power_off(struct hci_uart *hu)
 		pwrseq_disable(qcadev->pwrseq);
 		set_bit(QCA_BT_OFF, &qca->flags);
 		return;
-        }
+	}
 
 	switch (soc_type) {
 	case QCA_WCN3988:
@@ -2341,6 +2360,7 @@ static void qca_power_off(struct hci_uart *hu)
 
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 		gpiod_set_value_cansleep(qcadev->bt_en, 0);
 		msleep(100);
@@ -2892,6 +2912,7 @@ static const struct of_device_id qca_bluetooth_of_match[] = {
 	{ .compatible = "qcom,qca2066-bt", .data = &qca_soc_data_qca2066},
 	{ .compatible = "qcom,qca6174-bt" },
 	{ .compatible = "qcom,qca6390-bt", .data = &qca_soc_data_qca6390},
+	{ .compatible = "qcom,qca6595-bt", .data = &qca_soc_data_qca6595},
 	{ .compatible = "qcom,qca9377-bt" },
 	{ .compatible = "qcom,wcn3950-bt", .data = &qca_soc_data_wcn3950},
 	{ .compatible = "qcom,wcn3988-bt", .data = &qca_soc_data_wcn3988},

-- 
2.43.0

