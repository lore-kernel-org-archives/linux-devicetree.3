Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105400;
	b=I5EVCGcon3ExEC78pJ3tCrTLht8ZuqSioIsTUR1T4PEHfL5AEqgAPMbpYmdJdd1R/2tf
	 zNnMKpPD2Elwfg9mLEEtCpJub73EWIXwzcxZO5W7PZaDz+bAtV9aC/dSLppUlyZRpdtx7
	 OZODiiDezkkNU1mVpTueVK90Mhb7An1O/OCpZgwiiqCe84Jp9qtuwCu/JXhU12X+4n9h9
	 /DvZU/ioSN0ljguAVPzNps5DN8HPzIM3GyIrvqnSdJhcWAl4myE3PHKmfKOm0GgoSeoo/
	 Bzp37nU2GKxRZ18bpfVXtVOLF2Y/zXOedQvC47Iorxtir0YbERQ4cpQvZomdt7xI0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r69aM2A5r2vBdBpnoYnBrxxTY2Dx/GAMqtPI/2XB590=;
	b=VbImT6/eiQVVYXPI6+3U9MzLCWYgXXCpHt3EmQRx3bcsywFljWQUHuJ0sZhbNCkW7CSy
	 ODO0nCpMF/sva/pcw/iUK4AFyI9DTei9ImLKRVMk0DUh0robQnJlmb4cSgZCXFG8O7CdJ
	 5xxRnQF/aS8HFLoQqoJ4xxGcBltoavJ1IQtLLOEL1rWtq/ONTbxuPvTQ5p6scU13aSePA
	 oBqJQKPyRONdD1+qf2FLIIHodt+GjFTszFwoIB19PScW76dnXtQZm5rkUQDYDewm/9kEx
	 7gFaOyJCYrlnCoO36yRk6vkm7Hnil+QIjs4p076F7fn1So14u9c2gjzpH+uKixZOEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3XHk3R2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB846606A31A;
	Thu, 24 Dec 2026 09:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3XHk3R2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EE51F000D9;
	Thu, 24 Dec 2026 09:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105400;
	bh=r69aM2A5r2vBdBpnoYnBrxxTY2Dx/GAMqtPI/2XB590=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m3XHk3R2MWlh1j+H8IVA5OXCK4/Nt0cck8tIIAzZvDnN1wxnohcJOMp7PsTiSXyXA
	 s7kuqnLOFofOGGTbcqxNw8BqnMmIyU2qqvrj/M5wzRSPHbc4fz7I/p2mNhcrcE8Oh3
	 bGUVlAHbdAqFIu/+VNnjHba4XySnpuSvHGptykTnPesaxKMo7qqEykVCpX/wSEijkZ
	 r3zgwxgN12En8OsmX4x2yySabHvum6ngrOqgoDD9DTvApbUmWocA+MmK5VrCjWFkdX
	 6a5QsOAJW1rkKZRMLLzirnMW8MdlELwmfVe4p+NmVFjLEsCePhcdqMHh7BG37WdvaK
	 xceh+Egf0Yoyw==
Message-ID: <sashiko-outbox-287152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] Bluetooth: qca: add QCA6595 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qca6595-bt-support-v4-2-a83e8662037d@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v4-2-a83e8662037d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:43:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Bluetooth: qca: omit QCA_QCA6595 from
  qca_disable_soc_logging() switch
--

commit ecc21d50e9da9479a0a587adbc22b83b175f8b71
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

Bluetooth: qca: add QCA6595 support

This commit adds UART Bluetooth support for the Qualcomm QCA6595 (Genoa)
controller in btqca and hci_qca, including its firmware naming, power
sequencing handling, and device tree match entry.

> diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
> index 2b186de8f64da..7cc55852002a2 100644
> --- a/drivers/bluetooth/btqca.c
> +++ b/drivers/bluetooth/btqca.c

[ ... ]

> @@ -985,6 +996,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baud=
rate,
>  	case QCA_WCN3991:
>  	case QCA_WCN6750:
>  	case QCA_QCA2066:
> +	case QCA_QCA6595:
>  	case QCA_WCN6855:
>  	case QCA_WCN7850:
>  		/* get fw build info */

[Severity: Medium]
Should QCA_QCA6595 also be added to the qca_disable_soc_logging() switch
earlier in qca_uart_setup()?

Every other post-WCN3991 SoC disables SoC logging after NVM download.  If
QCA6595 firmware enables diagnostic logging by default, leaving it on
causes unsolicited debug ACL packets on QCA_DEBUG_HANDLE over UART,
waking HCI_IBS and adding avoidable RX overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-bt=
-support-v4-0-a83e8662037d@oss.qualcomm.com?part=3D2
