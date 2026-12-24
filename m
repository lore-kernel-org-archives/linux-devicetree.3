Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092605;
	b=p6BWMlGVD1+GhStL5h08ELt/4At6QtC0Do54oSvt+vAw3+DgCYodhfROqxvsxywCvkts
	 R+fpfjPmaSIssRegqtJESzIq7vTt+S9nbT+F7t1egM5IuGVOpywXDvFbWfPLuHuYECzWp
	 mLDDsamhBtpBjvy+7/hyPh0PIamC0BshS3mh2tPVBSadHXIxrI6omiizJSdfla12x8Bda
	 WELuWQjKaaS8IZfrmc3DK6HfwGgifoRNmoSNVkd1PnZzY/ratf/q+HQWW0Ewmsmnnok1E
	 7S5/h99p7dMqAFxRCfhMYYE5gqqc313sd95NWrxuEgc24aJDbJtiuqOd39/mzSqiDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Fy1Q80J5eXZ24+PO8B0B/ZB7gF4Rkmr9DsM4KyTR78=;
	b=J2FlVF5XiAMNjpvBGUOFbvgxmu98bhzCnv6hTQOYe6dnbKi1gr1xr2PARCTBay1jBLmD
	 +AlqqoIrXA0oCgjh2aim6ILYYlI2seIebJDqFDmtXySo2wSgwgOsK6IOiB9XjN48tmu1w
	 qqxJiC5gMNdAqGmcIu9XWMTzbnPe22aB3zqX7OswAblVnpGbtKGX0NNhGVUcl8VUFudau
	 mMY5xJjsQvtuS/jwS3RyoBuZKySuMGoid4t6lAO7ZCIw5Af0nJvgN2bXZvyFl/znwz9T2
	 aD/t+ewtZxdQEXmZCm1MMWk855o0S1aTPMsZUKFjTaNEMXCw5cuUNwlXHk4rx6W4xaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jddfJvjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E662606A31A;
	Thu, 24 Dec 2026 06:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jddfJvjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7FA91F000D9;
	Thu, 24 Dec 2026 06:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092605;
	bh=9Fy1Q80J5eXZ24+PO8B0B/ZB7gF4Rkmr9DsM4KyTR78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jddfJvjSmOK/Gcnmr32jtllsKE+hbOoqnxd2i+/2i191VI/v7NQSaEn05e7LB48Db
	 xyJlDF0cRyXQ0dx8YmqZFyz0JqI0VpBy8L1i41V9vnqv38BviovV5ajpCzT+utbIUm
	 cv3iUS48DpJ/4GeJjCGOFRucKkAMPi0pLVgZM9Hw42+AWGWB02bYhntssIOZTzP6q8
	 yU2SHa2fep/QCtV003jnwGViX78DuWUPAERX7tmFJDWMMQjVKZQnixkAd3cYDbnsfu
	 ttcOOnDKN5UMVGXgleiRyNsnjJydCzTJkapb4E4+NfMHw/r6U3uF6qLSt4UpLoYTCF
	 Ify8PJOXlnM+Q==
Message-ID: <sashiko-outbox-286916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] Bluetooth: qca: add QCA6595 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qca6595-bt-support-v1-2-a03ed9e00cf6@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v1-2-a03ed9e00cf6@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 06:10:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] Bluetooth: qca: qca_uart_setup() omits QCA_QCA6595 from SoC
  log disable
- [Medium] Bluetooth: hci_qca: qca_set_speed() omits QCA_QCA6595
  baudrate event wait
- [Low] dt-bindings: bluetooth: qca6595 example swaps firmware-name and
  repeats qca/
- [Low] Bluetooth: qca: qca_uart_setup() reads board ID unconditionally
  for QCA6595
--

commit 9c8cfdcf08a67ad18bc234086d03250b6eaaf248
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

Bluetooth: qca: add QCA6595 support

This commit adds UART Bluetooth driver support for the Qualcomm QCA6595
controller, including firmware and NVM file naming, speed and power
handling, and Device Tree matching.

> diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
> index 2b186de8f64da..428c21f899e08 100644
> --- a/drivers/bluetooth/btqca.c
> +++ b/drivers/bluetooth/btqca.c

[ ... ]

> @@ -860,7 +864,8 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baud=
rate,
>  	/* Give the controller some time to get ready to receive the NVM */
>  	msleep(10);
> =20
> -	if (soc_type =3D=3D QCA_QCA2066 || soc_type =3D=3D QCA_WCN7850)
> +	if (soc_type =3D=3D QCA_QCA2066 || soc_type =3D=3D QCA_QCA6595 ||
> +	    soc_type =3D=3D QCA_WCN7850)
>  		qca_read_fw_board_id(hdev, &boardid);
> =20
>  	/* Download NVM configuration */

[Severity: Low]
Should qca_read_fw_board_id() be called inside the QCA_QCA6595 case of
the else branch instead of unconditionally here?

When firmware_name is provided via Device Tree with an extension, this
board ID lookup is discarded, and when firmware_name has no extension,
the else path calls qca_read_fw_board_id() a second time.  Moving the
call into case QCA_QCA6595 (like case QCA_WCN6855) runs it once and only
when needed.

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

Every other SoC in the >=3D QCA_WCN3991 group disables SoC diagnostic
logging after NVM download.  If QCA6595 firmware enables logging by
default as those controllers do, omitting it leaves the chip streaming
unsolicited ACL debug packets on QCA_DEBUG_HANDLE while Bluetooth is up,
triggering recurring UART wakeups and hci_recv_diag() overhead.

> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index 7b4a5ac4f4734..cb877da9be261 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c

[ ... ]

> @@ -1521,6 +1523,7 @@ static int qca_set_speed(struct hci_uart *hu, enum =
qca_speed_type speed_type)
>  		case QCA_WCN3998:
>  		case QCA_WCN6750:
>  		case QCA_QCA2066:
> +		case QCA_QCA6595:
>  		case QCA_WCN6855:
>  		case QCA_WCN7850:
>  			hci_uart_set_flow_control(hu, true);
> @@ -1561,6 +1564,7 @@ static int qca_set_speed(struct hci_uart *hu, enum =
qca_speed_type speed_type)
>  		case QCA_WCN3998:
>  		case QCA_WCN6750:
>  		case QCA_QCA2066:
> +		case QCA_QCA6595:
>  		case QCA_WCN6855:
>  		case QCA_WCN7850:
>  			hci_uart_set_flow_control(hu, false);

[Severity: Medium]
Does QCA_QCA6595 also need to be added to the QCA_DROP_VENDOR_EVENT and
drop_ev_comp wait switches in qca_set_speed()?

As handled for WCN6750, WCN6855, and WCN7850 in commit c81ab223fd9d
("Bluetooth: hci_qca: Wait for baudrate change event on
WCN6750/6855/7850"), newer QCA controllers answer the untracked 0xfc48
baudrate command with an HCI_EV_CMD_COMPLETE event.  Without dropping and
waiting for that reply here, it reaches hci_recv_frame() during firmware
download as an unexpected event and skips confirming the baudrate switch.

[ ... ]

> @@ -2892,6 +2910,7 @@ static const struct of_device_id qca_bluetooth_of_m=
atch[] =3D {
>  	{ .compatible =3D "qcom,qca2066-bt", .data =3D &qca_soc_data_qca2066},
>  	{ .compatible =3D "qcom,qca6174-bt" },
>  	{ .compatible =3D "qcom,qca6390-bt", .data =3D &qca_soc_data_qca6390},
> +	{ .compatible =3D "qcom,qca6595-bt", .data =3D &qca_soc_data_qca6595},
>  	{ .compatible =3D "qcom,qca9377-bt" },
>  	{ .compatible =3D "qcom,wcn3950-bt", .data =3D &qca_soc_data_wcn3950},
>  	{ .compatible =3D "qcom,wcn3988-bt", .data =3D &qca_soc_data_wcn3988},

[Severity: Low]
Does the example in commit "dt-bindings: bluetooth: add qcom,qca6595-bt"
match how this driver parses firmware-name?

qcom,qca6595-bt.yaml sets firmware-name =3D "qca/gnbtfw20.tlv",
"qca/gnnv20.bin", which swaps the NVM (index 0) and rampatch (index 1)
order expected by qcom,bluetooth-common.yaml and qca_get_firmware_name()
/ qca_get_rampatch_name().  Because qca_uart_setup() also prepends "qca/"
to both entries, a DTS copied from the example fails with -ENOENT trying
to load qca/qca/gnnv20.bin as the rampatch and qca/qca/gnbtfw20.tlv as
the NVM.  The example should be firmware-name =3D "gnnv20.bin",
"gnbtfw20.tlv".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-bt=
-support-v1-0-a03ed9e00cf6@oss.qualcomm.com?part=3D2
