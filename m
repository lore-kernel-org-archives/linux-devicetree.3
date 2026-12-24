Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098643;
	b=EFDq7cG+1We4pKG2nxIww0pDmm9GhcG6cAKop5DzV4QYKl7qRe+soyl/S6uQ9la3dxwY
	 VVCu4ZSJ8TI+Em2qU/JfCa48BjgAUFBozWSywOVOTi/gyVZGiIiXIk4QPVG4fq0s5LGsh
	 kblAD0N2KdMJEHHGvEzClMvGGbbtPJ+/85wGFP8SruU6TpUNMl1TCpqZm82m1NQ91OMxU
	 Y4oJqWVHOdi6aG6Kp31mn82r9V1/OEfUvdwUcSwhls+P0xWTMeUq2uX7a3t88Jc9GctIl
	 n8GgVDpja06yJaFR2c/UcyiZFp5v67QjrzYb08A0PULOxWNbYI6MUL8eHiaqdEWnVqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098643;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3S6n8YTlqdWcvHkMdgLisEM0tjSTbMdenP+Rl7CITso=;
	b=JrU3CIHhSm36ybo6i+BhWh4P3fYYY+PaX7W/S1weIJYQNxmGZaKkRth0MDSF/QPM7lv+
	 i5NcWz5LSETMrrXEy0IyvqVPjtKvjZPLBIqje67sDGxJEPAhTT0OFXU8glltbmd885yLr
	 CVknJWmmyjkG2Z+xwkRs193tDo2PTcYmjmIWe05fMIwbxvczmIDUipYfuuUB/8FBev6No
	 AohTdgo6TPK22eS1Z8moSI/gkZx4HQKnTmg8pZDLlXhkCIasDGzS4OLM+IsawnszHOLTb
	 6YSnJaN7wOu1tYPWdHO+mbk4i3gZGR+8eTO18I7oMz//g3aIcOMTqPBg1it8Hofyvxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwfgI+de;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66B8606A31A;
	Thu, 24 Dec 2026 07:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwfgI+de
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35D0B1F000D9;
	Thu, 24 Dec 2026 07:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098643;
	bh=3S6n8YTlqdWcvHkMdgLisEM0tjSTbMdenP+Rl7CITso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZwfgI+deQuocwhqhKpPRYGCll8zk4/jChIMcGTnmmAtR/6sBp1YhoedSN18bDmeGU
	 XU/Eu6ch67r6kDSVYriDGqp19EKVeaB2jwgVtXiIbGf9zb9WFH4qRYtEZYe51vWH7c
	 PR8wFA9mX27/EoP4b8sVGVaBukrNXOTpO8X6Krkyr2LY+s0RQokGoVkdmpSMaGW6cf
	 bxLMFMruSIMBWzdkr+4sWaptDFrRCR02B+qSwBxvlkspAFgufSyT6gsxkTpEKy5Blz
	 yXhsG+BHJM1TY7dkvPgnwVJ8WduA/8nplZnOZOU1WnaWDQ6261Xb8VXHJH/rEGH+g/
	 U4CES4HZE4z4w==
Message-ID: <sashiko-outbox-287026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] Bluetooth: qca: add QCA6595 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qca6595-bt-support-v2-2-7c2117cba675@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v2-2-7c2117cba675@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 07:50:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] Bluetooth: qca: omit QCA_QCA6595 from
  qca_disable_soc_logging() switch
- [Medium] Bluetooth: hci_qca: omit QCA_QCA6595 from baudrate event
  drop/wait
- [Low] Bluetooth: qca: unconditional qca_read_fw_board_id() for
  QCA_QCA6595
--

commit 69db17e473695925acccad0db984b9ea347f0338
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

Bluetooth: qca: add QCA6595 support

This patch adds support for the Qualcomm QCA6595 UART Bluetooth
controller, including firmware naming, speed and power handling, and its
devicetree match entry.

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
Should qca_read_fw_board_id() be called inside case QCA_QCA6595: of the
NVM switch instead of here?

When firmware_name is set in devicetree with an extension, boardid is
never used and this EDL_GET_BID_REQ_CMD command is wasted. When
firmware_name has no extension, the branch below calls
qca_read_fw_board_id() a second time back-to-back. Moving the call into
case QCA_QCA6595: (like QCA_WCN6855) avoids both.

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

Every other SoC in the >=3D QCA_WCN3991 group disables SoC logging after
NVM download. If QCA6595 firmware enables diagnostic logging by default
like its siblings, omitting it leaves the controller emitting unsolicited
debug ACL packets on QCA_DEBUG_HANDLE through hci_recv_diag().

[ ... ]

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

[ ... ]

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
Does QCA_QCA6595 also need to be in the QCA_DROP_VENDOR_EVENT and
drop_ev_comp switches in qca_set_speed()?

As done in commit c81ab223fd9d ("Bluetooth: hci_qca: Wait for baudrate
change event on WCN6750/6855/7850"), sibling SoCs answer the raw 0xfc48
baudrate command with an HCI_EV_CMD_COMPLETE or HCI_EV_VENDOR event.

Without QCA_DROP_VENDOR_EVENT set, qca_recv_event() forwards that
untracked reply to hci_recv_frame() during firmware download, and the
driver skips waiting to confirm the baudrate transition completed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-bt=
-support-v2-0-7c2117cba675@oss.qualcomm.com?part=3D2
