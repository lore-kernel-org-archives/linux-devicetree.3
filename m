Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100851;
	b=MTItt7sYkM9bvjCNbCIKe3YvQY5001dzlSgVwQh66N9HL6gCy90GrQx6TyvtGE00wtDE
	 7EEDQaT4BUqx+pkYA4JCmWNmpV4B7eXJ2mc5wOB4+0tYTeBQXv6OlAPtK9nJZC9/MZh/P
	 LZbxW2LRKLZ8e1SgU1vCoFJDok3t5mjMO2En+4o7TigPgcTjI8kpHEYjS9OnMUpneelzb
	 6EpRCmmr2/zW5t8YF0cqkkrx9yTYcIXseRzZ+v6RPyyR+qhhWcrrdWhNg6Vl/zhS5+F/5
	 BlDoTuzlSk22nPErDETi+dn0vOCMOuEXGmz7oQ+huiTWn22W4ayhV+wxPbCi/OCza0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k5aQCcw7Ql+/V18jGRbpGitOoGBNdxbNKQvVze3Qd9M=;
	b=XS4DDoRy0ZV2Ct2ON6jIaLSKvgqPx7meU9ELrtWhcvvoFAHzJgO6/Z0OC02ubHmhHChF
	 9kwws87ObnUBWOrG6Su2fJa+TIbZiv786pQmN0vnn62isfGGTRKJqbTymy5K7jZIBopoR
	 vWfBWWm5BoJxgulCmk2altBq93yAz+2yu6b9a5ROs2LtPKM2P5525cvNIzNeYwN8XwQG8
	 tvKjR8D0vrKCS/J67HB4XG4YyOaNROc6pzu7xUsXL3KOUoI2NwE2qOX/yxNl3B/XajA49
	 62NnQSvNAB3CIR5qV6/IvKbhXG/KMfyWb4P8QnH8fT8lvQyQ7KNjVnCD5mrPPJBsiaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjOuuApp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C4A606A334;
	Thu, 24 Dec 2026 08:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjOuuApp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E16C1F000DA;
	Thu, 24 Dec 2026 08:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100850;
	bh=k5aQCcw7Ql+/V18jGRbpGitOoGBNdxbNKQvVze3Qd9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JjOuuAppT8J8o1o8chflBhgkQ6MRFITYYHseLAAg/Y7QFw6A5OGIoFt52Y0qF6Ngt
	 e51vesVHoaamXVjP3sRGBcGpbTSrJAkErsEELOgQCjsA6sodqxOaUkmlOzQsu4jiKk
	 gq/TF8Fv7Clvqc8mQJJyoAgv+hmVGoi+bR0SbGnMfnOBF72lqP+a3L8VbM68Y6Ufq0
	 QqHPBQ6iAnoTJGa33Cm7jjQWWmzZyztqR92Djopw2FdGh5K9KbV021Zu+Rt9DcmGKf
	 Neu5asRpzSZsdjV7JEC4wRDbxcWp+SXm9bb0lFPYuXmO7H8g1UtyyqdqMCJmJuZBlX
	 1qvRLw9ZLmUWw==
Message-ID: <sashiko-outbox-287062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] Bluetooth: qca: add QCA6595 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qca6595-bt-support-v3-2-49834b21deec@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v3-2-49834b21deec@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 08:27:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Bluetooth: qca: omit QCA_QCA6595 from
  qca_disable_soc_logging() switch
- [Low] Bluetooth: qca: redundant qca_read_fw_board_id() call for
  QCA_QCA6595
--

commit 475e8e22b30b67bdfec870422c0402f33e6ec4fb
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

Bluetooth: qca: add QCA6595 support

This commit adds UART driver support for the Qualcomm QCA6595 Bluetooth
controller, including firmware and NVM naming, power and baudrate
handling, and a whitespace cleanup in qca_power_off().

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
Should qca_read_fw_board_id() be moved into the QCA_QCA6595 case of the
NVM switch below?

Calling it before the firmware_name check issues an unused board-ID HCI
command when firmware_name has an extension, and duplicates the call in
the firmware_name branch when it does not.  Moving it into the
QCA_QCA6595 case (matching QCA_WCN6855) ensures the command is only sent
once when needed.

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
Was QCA_QCA6595 intentionally omitted from the qca_disable_soc_logging()
switch earlier in qca_uart_setup()?

Every other post-WCN3991 SoC (QCA_WCN3991, QCA_QCA2066, QCA_QCA6390,
QCA_WCN6750, QCA_WCN6855, and QCA_WCN7850) disables SoC logging there.

If QCA6595 firmware enables diagnostic logging by default like sibling
controllers, skipping it leaves the chip streaming unsolicited debug ACL
packets on QCA_DEBUG_HANDLE over UART, causing recurring RX interrupts,
IBS wakeups, and hci_recv_diag() traffic while Bluetooth is up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-bt=
-support-v3-0-49834b21deec@oss.qualcomm.com?part=3D2
